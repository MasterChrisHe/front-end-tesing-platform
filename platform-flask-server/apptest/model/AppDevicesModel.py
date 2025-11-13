from app import database

# 表：浏览器管理，管理Web自动化的浏览器及对应的数据配置
class AppDevices(database.Model):
    __tablename__ = "t_app_devices"
    id = database.Column(database.Integer, primary_key=True, autoincrement=True)
    name = database.Column(database.String(255), comment='设备名称')
    enName = database.Column(database.String(255), comment='设备英文名')
    project_id = database.Column(database.Integer, comment='项目id')
    devices_type = database.Column(database.Integer, comment='设备类型')
    devices_desc = database.Column(database.String(255), comment='设备描述')
    devices_state = database.Column(database.String(255), comment='设备状态，1-空闲、0-锁定')
    remote_host = database.Column(database.String(255), comment='远程URL')
    remote_port = database.Column(database.String(255), comment='远程端口')
    remote_path = database.Column(database.String(255), comment='远程路径')
    desired_capabilities =  database.Column(database.String(255), comment='连接信息')
    is_enabled = database.Column(database.String(255), comment='是否启用')
    create_time = database.Column(database.DateTime)