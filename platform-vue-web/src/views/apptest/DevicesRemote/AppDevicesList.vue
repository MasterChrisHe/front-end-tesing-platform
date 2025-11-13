<template>
  <!-- 搜索表单 -->
  <el-form  ref="searchFormRef" :inline="true"  :model="searchForm" class="demo-form-inline">
     <el-form-item label="浏览器名称：">
     <el-input v-model="searchForm.name" placeholder="根据名称筛选" clearable/>
     </el-form-item>

     <el-form-item label="所属项目：" prop="project_id">
     <el-select v-model="searchForm.project_id" placeholder="选择所属项目" clearable >
      <!-- 通过项目进行筛选-需要加载所有的项目的数据 -->
      <el-option v-for="project in projectList" :key="project.id" :label="project.project_name" :value="project.id" />     
     </el-select>
     </el-form-item>
    
     <el-row class="mb-4" type="flex" justify="end">
      <el-button type="primary" @click="loadData()">查询</el-button>
      <el-button type="warning" @click="onDataForm(-1)">新增数据</el-button>
     </el-row>
  </el-form>
  <!-- END 搜索表单 -->

  <!-- 数据表格 -->
  <el-table :data="tableData" style="width: 100%" max-height="500">
    <!-- 数据列 -->
    <el-table-column
      v-for="col in columnList"
      :prop="col.prop"
      :label="col.label"
      :key="col.prop"
      :show-overflow-tooltip="true"
    >
    <template #default="scope">
      <span v-if="col.prop === 'is_enabled'">  
          {{ scope.row.is_enabled === "false"?'否' : scope.row.is_enabled === "true"?'是':'-' }}
      </span> 
      <span v-if="col.prop === 'devices_state'" :style="getDevicesStateColor(scope.row.devices_state)">  
          {{ scope.row.devices_state === "1"?'空闲' : scope.row.devices_state === "0"?'锁定':'-' }}
      </span> 
    </template>
    </el-table-column>

    <!-- 操作 -->
    <el-table-column fixed="right" label="操作">
      <template #default="scope">
        <el-button link type="primary" size="small"  @click.prevent="onDataForm(scope.$index)">
          编辑
        </el-button>

        <el-button link type="primary" size="small"  @click.prevent="onDelete(scope.$index)">
          删除
        </el-button>

        <el-button link type="primary" size="small"  @click.prevent="upDataDevicesstate(scope.$index)">
          修改状态
        </el-button>

        <el-button  type="primary" size="small"  @click.prevent="showDevicesManage(scope.$index)">
          安装应用
        </el-button>
        
        <el-button  type="primary" size="small"  @click.prevent="openModal(scope.$index)">
          查看设备
        </el-button>


      </template>
    </el-table-column>

  </el-table>

  <!-- 分页 -->
  <div class="demo-pagination-block">
    <div class="demonstration"></div>
    <el-pagination
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :page-sizes="[10, 20, 30, 50]"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
    />
 </div>
  <!-- END 分页 -->


           <!-- 弹窗 - 增加功能：应用配置 弹窗加载执行记录 -->
           <el-dialog v-model="DevicesManageDialogFormVisible" style="width: 1400px">
     <el-form-item >
           <!-- 应用信息显示 -->
          <el-table :data="DevicesManageList">
          <el-table-column prop="name" label="应用名"  />
          <el-table-column prop="ref_name" label="引用变量"  :show-overflow-tooltip="true" />
          <el-table-column prop="app_appPackage" label="设备包名"  :show-overflow-tooltip="true" />
          <el-table-column prop="app_appActivity" label="设备启动页面" :show-overflow-tooltip="true" />
          <el-table-column prop="is_enabled" label="是否启用" :show-overflow-tooltip="true" >
            <template #default="scope">
              {{ scope.row.is_enabled === "0"?'否' : scope.row.is_enabled === "1"?'是':'-' }}
            </template>
          </el-table-column>
          <el-table-column prop="app_type" label="应用类型" :show-overflow-tooltip="true" />
          <br/>
          <el-table-column prop="path" label="应用路径" :show-overflow-tooltip="true" />
          <el-table-column label="操作" :show-overflow-tooltip="true">
            <template #default="scope">
                <el-button type="primary" size="small" @click.prevent="installApps(scope.$index)">安装应用</el-button>
            </template>
          </el-table-column>
          </el-table>

    </el-form-item>
  </el-dialog>


</template>
  
<script lang="ts" setup>
// 其他功能拓展
import { ref, reactive } from "vue";
import { queryByPage, deleteData } from "./AppDevices.js"; // 不同页面不同的接口
import { useRouter } from "vue-router";
const router = useRouter();

// 分页参数
const currentPage = ref(1);
const pageSize = ref(10);
const total = ref(0);

// 搜索条件初始化
const searchForm = reactive({ "name": "", "project_id": ""  ,"page_id": ""});

// 1. 加载对应的数据进行显示
// 1-1 表格列 - 不同页面不同的列
const columnList = ref([
  { prop: "id", label: "编号" },
  { prop: "name", label: "设备名称" },
  { prop: "devices_state", label: "设备状态" },
  // { prop: "enName", label: "设备英文名" },
  { prop: "devices_type", label: "设备类型" },
  { prop: "is_enabled", label: "是否启动" },
]);

// 1-2 表格数据
const tableData = ref([]);

// 1-3 加载页面数据
const loadData = () => {
  let searchData = searchForm;
  searchData["page"] = currentPage.value;
  searchData["pageSize"] = pageSize.value;

  queryByPage(searchData).then(
    (res: { data: { data: never[]; total: number; msg: string } }) => {
      tableData.value = res.data.data;
      console.log(res.data.data)
      total.value = res.data.total;
    }
  );
};
loadData();


// 2. 搜索功能 - 筛选表单
// 2-1 加载出来所有的项目的数据：所有需要增加一个项目当中增加一个接口查询所有的数据
import { queryAllProject} from "../project/AppProject.js"; // 不同页面不同的接口
// import { queryByPage as queryByPageAllProject} from "../project/AppProject.js"; // 不同页面不同的接口

const projectList = ref([{
  id: 0,
  project_name: '',
  project_desc: ''
}]);

function getProjectList() {
  queryAllProject().then((res) => {
    projectList.value = res.data.data;
  });
}
getProjectList();


// 2-2 变更页大小
const handleSizeChange = (val: number) => {
  console.log("页大小变化:" + val);
  pageSize.value = val;
  loadData();
};

// 2-3 变更页码
const handleCurrentChange = (val: number) => {
  console.log("页码变化:" + val);
  currentPage.value = val;
  loadData();
};

// 3. 打开表单 （编辑/新增）
const onDataForm = (index: number) => {
  let params_data = {};
  if (index >= 0) {
    params_data = {
      id: tableData.value[index]["id"],
    };
  }
  router.push({
    path: "/AppDevicesForm", // 不同页面不同的表单路径
    query: params_data,
  });
};

// 4. 删除项目
const onDelete = (index: number) => {
    deleteData(tableData.value[index]["id"]).then((res: {}) => {
    loadData();
  });
};


// -------------------------扩展
// 11. 增加功能：应用配置功能相关的操作
import { queryByPage as queryByPageListForDevices } from "../project/ApplicationManage.js"; // 不同页面不同的接口
import { updateData as  updateDataForDevices } from "../project/ApplicationManage.js"; // 不同页面不同的接口
import { insertData as  insertDataForDevices} from "../project/ApplicationManage.js"; // 不同页面不同的接口
import { deleteData as deleteDataForDevices } from "../project/ApplicationManage.js"; // 不同页面不同的接口

const DevicesManageList = ref([] as any[]); // 数据库数据列表数据
const currentApiHistoryPage = ref(1) // 页码
const DevicesManageDialogFormVisible = ref(false) // 是否展示弹窗
const currentProjectId = ref(0) // 当前展示的执行记录关联的 ProjectId
const currentDevicesId = ref(0) // 当前展示的执行记录关联的 Id（设备id）


// 11-1 显示当前弹窗信息
const showDevicesManage = (index: number) => {
    DevicesManageDialogFormVisible.value = true
    currentProjectId.value = tableData.value[index]["project_id"]
    currentDevicesId.value = tableData.value[index]["id"]
    console.log("当前添加数据库的ID",currentProjectId.value)
    loadDevicesManage(currentProjectId.value)
}

// 11-2 加载当中项目的数据
const loadDevicesManage = (index: number) => {
    let searchData = {}
    searchData["project_id"] = index
    searchData["page"] = currentApiHistoryPage.value
    searchData["pageSize"] = 100
    searchData["is_enabled"] = "1"
    queryByPageListForDevices(searchData).then((res: { data: { data: never[]; total: number; msg: string } }) => {
      DevicesManageList.value = res.data.data
    })
}


// -----------------安装应用的方法
import { installApps as installAppsForDevices } from "../project/ApplicationManage.js";
const installApps = (index: number) => {
   console.log("当前需要安装的设备ID是：",currentDevicesId.value)
   console.log("当前需要安装的应用ID是：",DevicesManageList.value[index]["id"])
   let searchData = {}
   searchData["devices_id"] = currentDevicesId.value
   searchData["app_id"] = DevicesManageList.value[index]["id"]

   installAppsForDevices(searchData).then((res: { data: { data: never[]; total: number; msg: string } }) => {
    //  不做别的操作
    })


}

// -----------------打开窗口
import { ElNotification } from 'element-plus'
const  openModal =(index: number) =>{
// 拼接得到对应的数据
// // 示例使用 - 固定数据
// const jsonData = {
//  "serverType": "local",
//  "server": {
//   "local": {
//          "hostname":"127.0.0.1",
//          "port": "4723",
//          "path": "/"
//      }
//  },
//  "caps": [
//   {
//      "type": "text",
//      "name": "appium:platformName",
//      "value": "Android"
//   },
//   {
//    "type": "text",
//      "name": "appium:platformVersion",
//      "value": "9"
//   },
//   {
//    "type": "text",
//      "name": "appium:deviceName",
//      "value": "emulator-5554"
//   },
//   {
//    "type": "text",
//      "name": "appium:noReset",
//      "value": true
//   },
//   {
//    "type": "text",
//      "name": "appium:automationName",
//      "value": "UiAutomator2"
//   },
//   {
//    "type": "text",
//      "name": "appium:newCommandTimeout",
//      "value": 5
//   },
//   {
//    "type": "text",
//      "name": "appium:connectHardwareKeyboard",
//      "value": true
//   }
//  ]
//   };
console.log("当前设备状态：",tableData.value[index]["devices_state"])
if (tableData.value[index]["devices_state"]==="0")
{
  // 状态为0 则不能查看设备
  ElNotification({
            title: '查看设备失败',
            message: '目前设备处于锁定状态，请稍等尝试',
            type: 'error',
            duration: 2000
          })
}
else
{
// 第一步： 获取数据并且遍历成想要的格式
const sourceDataArray = JSON.parse(tableData.value[index]["desired_capabilities"]); 
const transformedData = [  
  // 遍历源数据数组，为每个元素创建一个新对象，并添加'appium:'前缀到name属性  
  ...sourceDataArray.map(item => ({  
    type: 'text',  
    name: item.name, 
    value: item.placeholder  
  })),
]; 
const jsonData = {
 "serverType": "local",
 "server": {
  "local": {
         "hostname":tableData.value[index]["remote_host"],
         "port": tableData.value[index]["remote_port"],
         "path": tableData.value[index]["remote_path"]
     }
 },
 "caps": transformedData
};

// 第二步：
// 步骤 1: 将JSON对象转换为字符串 
 let jsonString = JSON.stringify(jsonData);  
// 步骤 2: 对字符串进行URL编码  
  let STATE_DATA = encodeURIComponent(jsonString);  
// 步骤 3：拼接对应的URL
  var url = import.meta.env.VITE_APP_APPIUM_INSPECTOR_URL+STATE_DATA ; 
// 步骤 4：可选的窗口参数
  var params = 'height=1080, width=1920, toolbar=no, menubar=no, scrollbars=no, resizable=no, location=no, status=no';
// 步骤 5：打开页面
  window.open(url, "在线元素分析", params)
}

}


//  ---------状态相关方法
// 设置字体颜色
function getDevicesStateColor(state) {  
      switch (state) {  
        case "1":  
          return { color: 'green' }; // 空闲为绿色  
        case "0":  
          return { color: 'red' }; // 锁定为红色 
        default:  
          return {}; // 其他情况默认颜色  
      }
 }  

 // 修改的方法
 // 修改的变量
const UpDevicesruleForm =reactive({
  id:0,
  devices_state:"1", // 默认值 1
}); 


import { updateData } from "./AppDevices.js"; // 不同页面不同的接口
const upDataDevicesstate = (index: number) => {
     // 添加数据的时候，设置项目对应的值
      // ruleForm.project_id = currentProjectId.value

      UpDevicesruleForm.id = tableData.value[index].id
      UpDevicesruleForm.devices_state = tableData.value[index].devices_state === '1' ? '0' : '1';
        
      updateData(UpDevicesruleForm).then((res: { data: { code: number; msg: string; }; }) => {
          if (res.data.code == 200) {
            // 重新加载一下数据 
            loadData()
          }
        });

};

</script>
  
  <style scoped>
.demo-pagination-block + .demo-pagination-block {
  margin-top: 10px;
}

.demo-pagination-block .demonstration {
  margin-bottom: 16px;
}

/* 更改 el-select 的宽度 */  
.el-select {  
  width: 200px; /* 设置你想要的宽度 */  
}  
</style>
  