import copy
import sys, allure
# 导入对应的webdriver
from appium import webdriver
from apprun.extend.keywords_base import Keywords
from apprun.extend.script import run_script
from apprun.core.globalContext import g_context
from apprun.utils.VarRender import refresh
# TODO 扩展-多文件执行：
from apprun.utils.DynamicTitle import dynamicTitle  # 动态标题


class TestRunner:
    def test_case_execute(self, caseinfo):
        driver = None  # 对象
        # allure 用例标题title，可按需拓展模块等...
        dynamicTitle(caseinfo)

        try:
            # TODO 1 : 确定我们需要打开的设备 ，我们对应的数据维护全局变量context当中
            # 先确认，然后初始化一个driver 这个你一定得告诉我浏览器类型
            _desiredCapabilities_config = g_context().get_dict("_devices")["desiredCapabilities"]
            # 获取对应的服务器数据：
            _appiumServer_config = g_context().get_dict("_devices")["appiumServer"]
            remote_host = _appiumServer_config["remoteHost"]
            remote_port = _appiumServer_config["remotePort"]
            remote_path = _appiumServer_config.get("remotePath", "")

            if remote_path == "/": remote_path = ""

            # 拼接URL
            appiumServer = f"http://{remote_host}:{remote_port}{remote_path}"
            driver = webdriver.Remote(appiumServer, _desiredCapabilities_config)

            # 单用例范围内的 变量数据
            local_context = caseinfo.get("context", {})
            keywords = Keywords(driver)

            # TODO 2: 执行前置脚本
            context = copy.deepcopy(g_context().show_dict())
            context.update(local_context)
            pre_script = refresh(caseinfo.get("pre_script", None), context)  # 全局变量+用例变量渲染
            if pre_script:
                for script in eval(pre_script):
                    run_script.exec_script(script, g_context().show_dict())

            # TODO 3: 准备执行用例 - 刷新用例内变量
            steps = caseinfo.get("steps", None)

            # 开始录屏
            driver.start_recording_screen()

            for step in steps:
                step_name = list(step.keys())[0]
                step_value = list(step.values())[0]
                # 刷新步骤内容的变量值
                context = copy.deepcopy(g_context().show_dict())
                context.update(local_context)
                step_value = eval(refresh(step_value, context))  # 全局变量+用例变量渲染
                print(f"开始执行步骤：{step_name} - {step_value}")
                with allure.step(step_name):
                    key = step_value["关键字"]
                    try:
                        key_func = keywords.__getattribute__(key)
                    except AttributeError as e:
                        print("没有这个关键字，动态加载：", e)
                        sys.path.append(g_context().get_dict("key_dir"))   # 告诉人家关键字方法在哪个位置
                        module = __import__(key)  # 动态引入模块(temp.py文件)   -- 获取python文件  key = hamifunction
                        class_ = getattr(module, key)    # -- 获取 当前python文件的类
                        key_func = class_(driver).__getattribute__(key)  # -- 获取当前类中的某个方法
                        print("动态加载的函数", key_func)

                    key_func(**step_value)  # 调用关键字方法
                    keywords.截图()
                    # 执行后置脚本

            # 结束录屏
            recording_screen = driver.stop_recording_screen()
            keywords.录屏(**{"MP4":recording_screen})


            # TODO 4: 后置脚本执行
            context = copy.deepcopy(g_context().show_dict())
            context.update(local_context)
            post_script = refresh(caseinfo.get("post_script", None), context)  # 全局变量+用例变量渲染
            if post_script:
                for script in eval(post_script):
                    run_script.exec_script(script, g_context().show_dict())
        finally:
            if driver is not None:
                driver.quit()
                # driver.close_app()
