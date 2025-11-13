import time

from selenium.webdriver.support.wait import WebDriverWait
from selenium.webdriver.remote.webdriver import WebDriver
from selenium.webdriver.support import expected_conditions as EC
import allure
from webrun.core.globalContext import g_context
import hashlib
from ddddocr import DdddOcr
from selenium.webdriver.support.ui import Select


class Keywords:
    driver = None

    def __init__(self, webdriver: WebDriver):
        self.driver = webdriver

    # 浏览器操作- 打开浏览器
    def open_browser(self, **kwargs):
        self.driver.get(kwargs["数据内容"])

    # 浏览器操作- 关闭浏览器
    def quit_browser(self, **kwargs):
        self.driver.quit()

    # 浏览器操作- 关闭当前窗口
    def close_browser(self, **kwargs):
        self.driver.close()

    # 浏览器操作- 最大化当前窗口
    def maximized_browser(self, **kwargs):
        self.driver.maximize_window()

    # 浏览器操作- 切换最新的窗口
    def switch_to_latest_handle(self, **kwargs):
        handle = self.driver.window_handles[-1]
        self.driver.switch_to.window(handle)

    # 浏览器操作- 切换指定的窗口
    def switch_to_appoint_handle(self, **kwargs):
        index = int(kwargs["数据内容"])
        handle = self.driver.window_handles[index]
        self.driver.switch_to.window(handle)

    # iframe切换 - 切换到指定窗口
    def iframe_switch_to(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        # 先获得iframe对象
        iframeData = self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"])
        # 再切换进iframe
        self.driver.switch_to.frame(iframeData)

    # iframe切换 - 退出到上一层
    def iframe_to_parent_frame(self, **kwargs):
        self.driver.switch_to.parent_frame()

    # iframe切换 - 退出到最外层
    def iframe_to_default_content(self, **kwargs):
        self.driver.switch_to.default_content()

    # 元素操作-输入内容
    def input_context(self, **kwargs):
        # self.driver.find_element(kwargs["定位方式"],kwargs["目标对象"]).send_keys(kwargs["数据内容"])

        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]
        self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).send_keys(kwargs["数据内容"])

    # 元素操作-点击元素
    def option_click(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]
        self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).click()

    # 等待-强制等待
    def wait_sleep(self, **kwargs):
        time.sleep(int(kwargs["数据内容"]))

    # 等待-隐式等待
    def im_sleep(self, **kwargs):
        self.driver.implicitly_wait(int(kwargs["数据内容"]))

    # 等待-显示等待
    def ec_sleep(self, **kwargs):
        wait = WebDriverWait(self.driver, int(kwargs["数据内容"]))
        element = wait.until(EC.presence_of_element_located(kwargs["目标对象"]))

    # 断言处理 - 断言浏览器标题
    def assert_browser_title(self, **kwargs):
        assert EC.title_is(kwargs["数据内容"])(self.driver)

    # 断言处理 - 断言当前Url
    def assert_browser_url(self, **kwargs):
        assert EC.url_to_be(kwargs["数据内容"])(self.driver)

    # 断言处理 - 相等
    def assert_text_eql(self, **kwargs):
        # 预期值
        target = kwargs["数据内容"]
        # 当前值
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        current = self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).text
        print(f"判断是否相等,{target} - {current}")
        assert current == target

    # 断言处理 - 不相等
    def assert_text_noeql(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        assert self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).text != kwargs["数据内容"]

    # 断言处理 - 包含
    def assert_text_in(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        assert kwargs["数据内容"] in self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).text

    # 断言处理 - 大于
    def assert_text_gre(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        assert self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).text > kwargs["数据内容"]

    # 断言处理 - 小于
    def assert_text_less(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        assert self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).text < kwargs["数据内容"]

    # 断言处理 - 不包含
    def assert_text_notin(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        assert kwargs["数据内容"] not in self.driver.find_elements(ele_data["定位方式"], ele_data["目标对象"])

    def 截图(self):
        allure.attach(self.driver.get_screenshot_as_png(), "截图快照", allure.attachment_type.PNG)  # 截图

    def mysql_sql_exec(self, **kwargs):
        print("执行SQL:", kwargs["SQL"])
        import pymysql
        from pymysql import cursors
        config = {"cursorclass": cursors.DictCursor}
        # 读取全局变量 - 根据选择的数据 读取指定的数据库配置 连接对应的数据库
        db_config = g_context().get_dict("_database")[kwargs["数据库"]]
        config.update(db_config)
        con = pymysql.connect(**config)
        cur = con.cursor()
        cur.execute(kwargs["SQL"])
        rs = cur.fetchall()
        cur.close()
        con.close()
        print("数据库查询结果:", rs)

        var_names = kwargs["引用变量"]
        result = {}
        for i, data in enumerate(rs, start=1):
            for j, value in enumerate(var_names):
                result[f'{var_names[j]}_{i}'] = data.get(var_names[j])  # 根据变量名称找读取出来的内容
        g_context().set_by_dict(result)
    
    # 数据库查询-下拉列表
    def mysql_query_exec(self, **kwargs):
        import pymysql
        from pymysql import cursors
        # TODO 1. 从context.yaml 获取对应数据库数据
        db_config = g_context().get_dict("_database")[kwargs["_数据库"]]

        # TODO 2. 进行数据的解析
        config = {
            "host": db_config['host'],
            "user": db_config['username'],
            "password": db_config['password'],
            "port": db_config['port'],
            "db": db_config['database'],
            "cursorclass": cursors.DictCursor}

        # TODO 3. 执行对应的SQL拿到数据
        con = pymysql.connect(**config)
        cur = con.cursor()
        # cur.execute(SQL)
        cur.execute(kwargs["SQL"])
        rs = cur.fetchall()
        cur.close()
        con.close()
        print("数据库查询结果:", rs)

        # TODO 4. 遍历生成对应的数据
        var_names = kwargs["引用变量"].split(',')
        result = {}
        for i, data in enumerate(rs, start=1):
            for j, value in enumerate(var_names):
                result[f'{var_names[j]}_{i}'] = data.get(var_names[j])  # 根据变量名称找读取出来的内容

        # TODO 5. 把对应的数据写入到全局遍历中
        g_context().set_by_dict(result)
        print("全局变量的数据为：", g_context().show_dict())

    # 元素 - 图片数字验证码识别
    def image_recognition(self, **kwargs):
        print("---开始图片识别---")
        ocr = DdddOcr()
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        file_name = "img.png"

        self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"]).screenshot(file_name)

        # 打开我的图片binary_pic  取个名字code read进行读
        with open(file_name, 'rb') as code:
            v_img = code.read()
            # 读图片里面的内容  以后你们碰到了阴影 一般.出来的代码是最正确
            result = ocr.classification(v_img)
            print("识别出来的结果为", result)

        var_names = kwargs["引用变量"]
        g_context().set_by_dict({var_names: result})

    # 下拉列表：select_option_index 指定index进行获取
    def select_option_index(self, **kwargs):
        print("---操作下拉列表---")
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        # 下标，默认为0
        index = 0
        if int(kwargs["数据内容"]) > 0:
            index = int(kwargs["数据内容"])

        select_element = self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"])
        select_values = Select(select_element).options
        select_values[index].click()
        time.sleep(10)

    # 下拉列表：select_option_random 随机从下拉列表选择
    def select_option_random(self, **kwargs):
        print("---操作下拉列表---")
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        select_element = self.driver.find_element(ele_data["定位方式"], ele_data["目标对象"])
        select_values = Select(select_element).options
        import random
        index = random.randint(0, len(select_values) - 1)  # 不能超过边界
        select_values[index].click()
        time.sleep(10)

    def cookie_verify(self, **kwargs):
        import json
        Data = json.loads(kwargs["数据内容"])
        self.driver.add_cookie(Data)
        # 刷新下页面  一定要刷新一下
        time.sleep(3)
        self.driver.refresh()