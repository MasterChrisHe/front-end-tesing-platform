# 镜像 ：  https://pypi.tuna.tsinghua.edu.cn/simple
# 准备的包： flask flask_sqlalchemy flask_script pymysql flask_cors
# flask == 2.0.2
from flask import Flask
from flask_sqlalchemy import SQLAlchemy
# from flask_script import Manager
from flask_cors import CORS
from flask_jwt_extended import JWTManager

# 创建 flask 实例

application = Flask(__name__)
application.config.from_pyfile('config/dev_settings.py')  # 加载配置
CORS(application, resources=r'/*')
database = SQLAlchemy()
database.init_app(application)
jwt = JWTManager()  # jwt 用来生成token
jwt.init_app(application)

# 启动程序
if __name__ == '__main__':
    try:
        # 注册模块的接口路由信息
        from login.api import LoginController
        application.register_blueprint(LoginController.module_route)

        from sysmanage.api import UserController
        application.register_blueprint(UserController.module_route)

        # api 接口
        from apitest.api import ApiInfoController
        application.register_blueprint(ApiInfoController.module_route)

        from apitest.api import ApiProjectContoller
        application.register_blueprint(ApiProjectContoller.module_route)

        from apitest.api import ApiModuleController
        application.register_blueprint(ApiModuleController.module_route)

        from apitest.api import ApiCollectionController
        application.register_blueprint(ApiCollectionController.module_route)

        from apitest.api import ApiCaseController
        application.register_blueprint(ApiCaseController.module_route)

        from apitest.api import ApiHistoryController
        application.register_blueprint(ApiHistoryController.module_route)

        # web 接口
        from webtest.api import WebProjectContoller
        application.register_blueprint(WebProjectContoller.module_route)

        from webtest.api import WebDbBaseController
        application.register_blueprint(WebDbBaseController.module_route)

        from webtest.api import WebBrowserController
        application.register_blueprint(WebBrowserController.module_route)

        from webtest.api import WebKeyWordController
        application.register_blueprint(WebKeyWordController.module_route)

        from webtest.api import WebOperationTypeController
        application.register_blueprint(WebOperationTypeController.module_route)

        from webtest.api import WebInfoController
        application.register_blueprint(WebInfoController.module_route)

        from webtest.api import WebInfoStepContoller
        application.register_blueprint(WebInfoStepContoller.module_route)

        from webtest.api import WebReportViewerContoller
        application.register_blueprint(WebReportViewerContoller.module_route)
        
        from webtest.api import WebCollectionInfoController
        application.register_blueprint(WebCollectionInfoController.module_route)

        from webtest.api import WebCollectionDetailController
        application.register_blueprint(WebCollectionDetailController.module_route)

        from webtest.api import WebHistoryController
        application.register_blueprint(WebHistoryController.module_route)

        from webtest.api import WebInfoPreController
        application.register_blueprint(WebInfoPreController.module_route)

        from webtest.api import WebPageController
        application.register_blueprint(WebPageController.module_route)

        from webtest.api import WebLocationMethodController
        application.register_blueprint(WebLocationMethodController.module_route)

        from webtest.api import WebEleManageController
        application.register_blueprint(WebEleManageController.module_route)

        # app 接口
        from apptest.api import AppProjectContoller
        application.register_blueprint(AppProjectContoller.module_route)

        from apptest.api import AppDbBaseController
        application.register_blueprint(AppDbBaseController.module_route)


        from apptest.api import AppKeyWordController
        application.register_blueprint(AppKeyWordController.module_route)

        from apptest.api import AppOperationTypeController
        application.register_blueprint(AppOperationTypeController.module_route)

        from apptest.api import AppInfoController
        application.register_blueprint(AppInfoController.module_route)

        from apptest.api import AppInfoStepContoller
        application.register_blueprint(AppInfoStepContoller.module_route)

        from apptest.api import AppReportViewerContoller
        application.register_blueprint(AppReportViewerContoller.module_route)

        from apptest.api import AppCollectionInfoController
        application.register_blueprint(AppCollectionInfoController.module_route)

        from apptest.api import AppCollectionDetailController
        application.register_blueprint(AppCollectionDetailController.module_route)

        from apptest.api import AppHistoryController
        application.register_blueprint(AppHistoryController.module_route)

        from apptest.api import AppInfoPreController
        application.register_blueprint(AppInfoPreController.module_route)

        from apptest.api import AppPageController
        application.register_blueprint(AppPageController.module_route)

        from apptest.api import AppLocationMethodController
        application.register_blueprint(AppLocationMethodController.module_route)

        from apptest.api import AppEleManageController
        application.register_blueprint(AppEleManageController.module_route)

        # App增加的功能
        from apptest.api import ApplicationController
        application.register_blueprint(ApplicationController.module_route)

        from apptest.api import AppDevicesController
        application.register_blueprint(AppDevicesController.module_route)

        # 启动程序
        import sys

        sys.exit(application.run())
    except Exception as e:
        import traceback
        traceback.print_exc()
