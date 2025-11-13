import base64

import allure
from apprun.core.globalContext import g_context
import hashlib
import requests
import jsonpath
import re
from appium.webdriver.common.appiumby import AppiumBy
from appium.webdriver.common.appiumby import By
import time
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.common.exceptions import TimeoutException


class Keywords:
    driver = None

    def __init__(self, driver):
        self.driver = driver

    def open_app(self, **kwargs):
        """
        打开应用

        ：param 应用包名: 必填，当前要启动的应用包名
        ：param 活动页面：必填，启动的活动页面，可以通过：adb shell dumpsys window | findstr "mCurrent" 获取
        """
        self.driver.start_activity(kwargs["应用包名"], kwargs["活动页面"])

    def input_context(self, **kwargs):
        """
        元素操作-输入内容

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 数据内容：必填，对应的填写的数据
         ：param INDEX：非必填，下标，默认为0
        """
        eles_list = self.find_eles(**kwargs)  # 结合显示等待去进行操作
        eles_list.send_keys(kwargs["数据内容"])

    def option_click(self, **kwargs):
        """
        元素操作-点击元素

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param INDEX：非必填，下标，默认为0
        """
        eles_list = self.find_eles(**kwargs)
        eles_list.click()

    def wait_sleep(self, **kwargs):
        """
        强制等待

         ：param 数据内容：必填，对应的填写的数据
        """
        time.sleep(int(kwargs["数据内容"]))

    def assert_text_eql(self, **kwargs):
        """
       断言处理 - 相等

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 期望数据：期望数据的请求数据
         ：param INDEX：非必填，下标，默认为0
        """
        # 预期值
        target = kwargs["期望数据"]
        # 当前值
        current = self.driver.find_eles(**kwargs).text
        print(f"判断是否相等,{target} - {current}")
        assert current == target

    def assert_text_noeql(self, **kwargs):
        """
       断言处理 - 不相等

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 期望数据：期望数据的请求数据
         ：param INDEX：非必填，下标，默认为0
        """
        # 预期值
        target = kwargs["期望数据"]
        # 当前值
        current = self.driver.find_eles(**kwargs).text
        print(f"判断是否不相等,{target} - {current}")
        assert current != target


    def assert_text_in(self, **kwargs):
        """
       断言处理 - 包含

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 期望数据：期望数据的请求数据
         ：param INDEX：非必填，下标，默认为0
        """
        # 预期值
        target = kwargs["期望数据"]
        # 当前值
        current = self.find_eles(**kwargs).text
        print(f"判断是否相等,{target} - {current}")
        assert target in current

    def assert_text_gre(self, **kwargs):
        """
       断言处理 - 期望大于实际

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 期望数据：期望数据的请求数据
         ：param INDEX：非必填，下标，默认为0
        """
        # 预期值
        target = kwargs["期望数据"]
        # 当前值
        current = self.find_eles(**kwargs).text
        print(f"判断期望结果大于实际结果：{target} - {current}")
        assert target > current

    def assert_text_less(self, **kwargs):
        """
       断言处理 - 断言处理 - 期望小于实际

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 期望数据：期望数据的请求数据
         ：param INDEX：非必填，下标，默认为0
        """
        # 预期值
        target = kwargs["期望数据"]
        # 当前值
        current = self.find_eles(**kwargs).text
        print(f"判断期望结果小于实际结果：{target} - {current}")
        assert target < current

    def page_swipe(self, **kwargs):
        """
        可以支持从某个元素滑动多少像素，上滑或者下滑

         ：param 定位方式：必填，"id", "xpath", "link text", "partial link text", "name", "tag name", "class name", "css selector"
         ：param 目标对象：必填，对应定位方式的值
         ：param 滑动方向 : up 代表上滑动  down 代表下滑动
         ：param 滑动像素 : 整数，比如 500
        """
        # 找到目标元素
        element = self.find_eles(**kwargs)

        # 获取目标元素的中心点坐标
        x = element.location['x'] + element.size['width'] / 2
        y = element.location['y'] + element.size['height'] / 2

        # 滑动到该元素
        if kwargs["滑动方向"] == "up":
            self.driver.swipe(x, y, x, y - int(kwargs["滑动像素"]))
        else:
            self.driver.swipe(x, y, x, y + int(kwargs["滑动像素"]))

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

    def 截图(self):
        allure.attach(self.driver.get_screenshot_as_png(), "截图快照", allure.attachment_type.PNG)  # 截图

    @allure.step("整体流程录屏")
    def 录屏(self, **kwargs):
        with open("file.mp4", "wb") as fp:
            fp.write(base64.b64decode(kwargs["MP4"]))
        allure.attach.file("file.mp4")

    def wait_for_element_visible(self, locator, timeout=20):
        """
        等待元素可见
        :param locator: 定位器，如 (By.ID, 'element_id')
        :param timeout: 等待超时时间，默认为20秒
        :return: None
        """
        try:
            ele = WebDriverWait(self.driver, timeout).until(
                EC.visibility_of_all_elements_located(locator)
            )  # visibility_of_element_located 返回一个数据
            print("当前得到元素是：", ele)
            return ele
        except TimeoutException:
            print(f"元素 {locator} 在 {timeout} 秒不可见.")

    # 结合全局变量中的元素进行元素显示等待操作
    def find_eles(self, **kwargs):
        key = hashlib.md5(str(kwargs["_页面元素"]).encode()).hexdigest()
        # # 从全局变量获取对应的元素ele_data
        all_ele_data = g_context().get_dict("_page_element")
        ele_data = all_ele_data[key]

        locator = (ele_data["定位方式"], ele_data["目标对象"])
        eles_list = self.wait_for_element_visible(locator)

        if len(eles_list) == 1:
            return eles_list[0]
        else:
            index = int(kwargs.get("INDEX", 0))
            return eles_list[index]  # 返回对应下标的数据
