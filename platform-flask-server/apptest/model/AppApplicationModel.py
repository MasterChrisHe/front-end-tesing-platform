from app import database


# 表： 数据库信息表，维护对应的Web项目的数据库表
class Application(database.Model):
    __tablename__ = "t_app_application"
    id = database.Column(database.Integer, primary_key=True, autoincrement=True)
    project_id = database.Column(database.Integer, comment='项目ID')
    name = database.Column(database.String(255), comment='连接名')
    ref_name = database.Column(database.String(255), comment='引用变量')
    app_type = database.Column(database.String(255), comment='设备类型')
    app_appPackage = database.Column(database.String(255), comment='应用包名')
    app_appActivity = database.Column(database.String(255), comment='应用启动页面')
    path = database.Column(database.String(255), comment='包路径')
    is_enabled = database.Column(database.String(255), comment='是否启用')
    create_time = database.Column(database.DateTime)
