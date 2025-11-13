import os
import sys
import pytest

from apprun.core.CasesPlugin import CasesPlugin


def run():
    # 获取 python运行参数
    # 1. 读取命令行传入的参数
    pytest_cmd_config = []
    for arg in sys.argv:
        if arg.startswith("-"):
            pytest_cmd_config.append(arg)

    print(os.path.join(os.path.dirname(__file__), "core/AppTestRunner.py"))
    # 2. 构建pytest参数
    pytest_args = [os.path.join(os.path.dirname(__file__), "core/AppTestRunner.py")]
    pytest_args.extend(pytest_cmd_config)

    print("run pytest：", pytest_args)

    pytest.main(pytest_args, plugins=[CasesPlugin()])


if __name__ == '__main__':
    # 测试执行入口
    print(os.path.join(os.path.dirname(__file__), 'core', "AppTestRunner.py"))
    pytest_args = ["-s", "-v", "--capture=sys",
                   os.path.join(os.path.dirname(__file__), 'core', "AppTestRunner.py"),
                   "--clean-alluredir",
                   "--alluredir=allure-results",
                   "--type=yaml",  # 文件运行的类型，目前你们不用改
                   "--cases=..\examples\\fa074cc6-0ba3-4d0f-bb17-40a38a77fd40",  # 用例路径， 直接用，也不用改
                   "--keyDir=/keywords"  # 如果没有这个关键字则会进行动态加载
                   ]
    print("run pytest：", pytest_args)
    pytest.main(pytest_args, plugins=[CasesPlugin()])

    # 集成 allure 示例
    os.system(r"allure generate -c -o allure-report")  # 等于你在命令行里面执行 allure
