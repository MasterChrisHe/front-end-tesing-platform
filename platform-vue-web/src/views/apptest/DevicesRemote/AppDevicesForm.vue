<template>
  <el-form
    ref="ruleFormRef"
    :model="ruleForm"
    :rules="rules"
    label-width="120px"
    class="demo-ruleForm"
    status-icon
  >
  <div class="form-wrapper">
      <div class="form-info">| 基础信息</div>
      <el-form-item class="form-buttons">
      <el-button type="primary" @click="submitForm(ruleFormRef)" >提交</el-button>
      <el-button @click="resetForm(ruleFormRef)">清空</el-button>
      <el-button @click="closeForm()">关闭</el-button>
      </el-form-item>
    </div>

    <el-form-item label="编号" prop="id" >
      <el-input v-model="ruleForm.id" disabled />
    </el-form-item>
    <el-form-item label="设备名称" prop="name" >
      <el-input v-model="ruleForm.name"  placeholder="请输入设备名称"/>
    </el-form-item>
    <el-form-item label="设备英文名" prop="enName"  >
      <el-input v-model="ruleForm.enName" placeholder="请输入设备英文名称"/>
    </el-form-item>
    <el-form-item label="设备类型" prop="devices_type">
    <el-select v-model="ruleForm.devices_type" placeholder="应用类型" clearable  filterable >
            <el-option v-for="item in optionsDevicesType"  :key="item.value" :label="item.label"  :value="item.value" />
          </el-select>
    </el-form-item>
    <el-form-item label="所属项目ID" prop="project_id">
      <el-select  v-model="ruleForm.project_id" placeholder="选择所属项目" clearable  filterable >
        <el-option
          v-for="project in projectList"
          :key="project.id"
          :label="project.project_name"
          :value="project.id"
        />
      </el-select>
    </el-form-item>
    
    <el-form-item label="是否启动" prop="is_enabled">
      <el-radio-group v-model="ruleForm.is_enabled" class="ml-4">
        <el-radio value="true" size="large">启动</el-radio>
        <el-radio value="false" size="large">不启动</el-radio>
      </el-radio-group>
    </el-form-item>

    <el-form-item label="备注信息" prop="devices_desc">
      <el-input v-model="ruleForm.devices_desc" :rows="2"  type="textarea" placeholder="请输入备注信息"/>
    </el-form-item> 

    <!-- AppiumServer信息 -->
    <div class="form-wrapper">
    <div class="form-info">| AppiumServer信息</div>
    </div>

    <el-form-item label="远程主机" prop="remote_host" >
      <el-input v-model="ruleForm.remote_host" placeholder="请输入远程地址，比如：127.0.0.1" />
    </el-form-item>
    <el-form-item label="远程端口" prop="remote_port" >
      <el-input v-model="ruleForm.remote_port" placeholder="请输入远程端口，比如：4723" />
    </el-form-item>
    <el-form-item label="远程路径" prop="remote_path" >
      <el-input v-model="ruleForm.remote_path" placeholder="请输入远程路径，比如：/" />
    </el-form-item>
    <!-- END - AppiumServer信息 -->

    <!-- DesiredCapabilities信息 -->
    <div class="form-wrapper">
    <div class="form-info">| DesiredCapabilities信息</div>
    </div>

              <!-- 2-1 变量描述的数据显示部分 -->
     <el-table  :data="ruleForm.desired_capabilities"   class="table_data"   max-height="250" >
          <el-table-column prop="name" label="变量名" style="width: 40%" />
          <el-table-column prop="placeholder" label="变量值" style="width: 40%" />
          <el-table-column fixed="right" label="删除" style="width: 15%">
            <template #default="scope">
              <el-button link  type="primary"   size="small"  @click.prevent="deleteVars(scope.$index)">
                删除
              </el-button>
            </template>
          </el-table-column>
      </el-table>
      
       <!-- 2-2 添加变量描述位置 -->
       <div class="input-group">
          <el-input v-model="vars.name" placeholder="变量名" style="width: 30%"  />
          <el-input v-model="vars.placeholder" placeholder="变量值" style="width: 30%"  />
          <el-button style="width: 20%" @click="onAddVars">添加</el-button>
       </div>


    <!-- END - DesiredCapabilities信息 -->
  </el-form>
</template>
  
<script lang="ts" setup>
import { ref, reactive } from "vue";
import { queryById, insertData, updateData } from "./AppDevices.js"; // 不同页面不同的接口
import type { FormInstance, FormRules } from "element-plus";
import { useRouter } from "vue-router";

const router = useRouter();

// 1. 表单实例：用于默认数据，比如提交的时候
const ruleFormRef = ref<FormInstance>();

// 1-1 初始化保存数据的表单数据
const ruleForm = reactive({
  id: 0,
  name: "",
  enName: "",
  devices_type:"",
  devices_desc: "",
  devices_state: "1", // 默认空闲状态
  project_id: "",
  remote_host:"",
  remote_port:"",
  remote_path:"",
  is_enabled: "true",
  desired_capabilities: [] as any[],
  // desired_capabilities:[] as any[]
});


// 2. 加载对应的所有项目的数据
import { queryAllProject } from "../project/AppProject.js"; // 不同页面不同的接口
const projectList = ref([
  {
    id: 0,
    project_name: "",
    project_desc: "",
  },
]);
function getProjectList() {
  queryAllProject().then((res) => {
    projectList.value = res.data.data;
  });
}
getProjectList();

// 3. 确定页面的必填字段
// 表单验证规则
const rules = reactive<any>({
  name: [{ required: true, message: "必填项", trigger: "blur" }],
  enName: [{ required: true, message: "必填项", trigger: "blur" }],
  project_id: [{ required: true, message: "必填项", trigger: "blur" }],
  state_value: [{ required: true, message: "必填项", trigger: "blur" }],
  remote_host: [{ required: true, message: "必填项", trigger: "blur" }],
  remote_port: [{ required: true, message: "必填项", trigger: "blur" }],
  remote_path: [{ required: true, message: "必填项", trigger: "blur" }],
  is_enabled: [{ required: true, message: "必填项", trigger: "blur" }],
});

// 4. 提交功能
// 提交表单
const submitForm = async (form: FormInstance | undefined) => {
  if (!form) return;
  await form.validate((valid, fields) => {
    if (!valid) {
      return;
    }
    // 有ID代表是修改，没有ID代表是新增
    if (ruleForm.id > 0) {
      updateData({
        id: ruleForm.id,
        name: ruleForm.name,
        enName: ruleForm.enName,
        project_id: ruleForm.project_id,
        devices_type: ruleForm.devices_type,
        devices_state: ruleForm.devices_state,
        devices_desc: ruleForm.devices_desc,
        remote_host:ruleForm.remote_host,
        remote_port:ruleForm.remote_port,
        remote_path:ruleForm.remote_path,
        desired_capabilities: JSON.stringify(ruleForm.desired_capabilities),
        is_enabled: ruleForm.is_enabled
      }).then((res: { data: { code: number; msg: string; }; }) => {
        if (res.data.code == 200) {
          router.push('/AppDevicesList'); // 跳转回列表页面
        }
      });
    } else {
      insertData({
        id: ruleForm.id,
        name: ruleForm.name,
        enName: ruleForm.enName,
        project_id: ruleForm.project_id,
        devices_type: ruleForm.devices_type,
        devices_state: ruleForm.devices_state,
        devices_desc: ruleForm.devices_desc,
        remote_host:ruleForm.remote_host,
        remote_port:ruleForm.remote_port,
        remote_path:ruleForm.remote_path,
        desired_capabilities: JSON.stringify(ruleForm.desired_capabilities),
        is_enabled: ruleForm.is_enabled
      }).then((res: { data: { code: number; msg: string; }; }) => {
        console.log(res)
        if (res.data.code == 200) {
          router.push('/AppDevicesList'); // 跳转回列表页面
        }
      });
    }
  });
};
// 5. 编辑功能
// 5-1 加载表单数据
const loadData = async (id: number) => {
  const res = await queryById(id);
  ruleForm.id = res.data.data.id;
  ruleForm.name = res.data.data.name;
  ruleForm.enName = res.data.data.enName;
  ruleForm.project_id = res.data.data.project_id;
  ruleForm.devices_type = res.data.data.devices_type;
  ruleForm.devices_desc = res.data.data.devices_desc;
  ruleForm.remote_host = res.data.data.remote_host;
  ruleForm.remote_port = res.data.data.remote_port;
  ruleForm.remote_path = res.data.data.remote_path;
  ruleForm.is_enabled = res.data.data.is_enabled;
  ruleForm.desired_capabilities = JSON.parse(res.data.data.desired_capabilities);
};

// 5-2 如果有id参数，说明是编辑，需要获取数据
let query_id = router.currentRoute.value.query.id;
ruleForm.id = query_id ? Number(query_id) : 0;
if (ruleForm.id > 0) {
  loadData(ruleForm.id);
}


// 6 清空--重置表单
const resetForm = (form: FormInstance | undefined) => {
  if (!form) return;
  form.resetFields();
};

// 7 关闭表单 - 回到数据列表页
const closeForm = () => {
  router.push("/AppDevicesList");
};



// ----------------
// 11-5 下拉列表的值-数据库类型
const optionsDevicesType = [
  {
    value: 'IOS',
    label: 'IOS',
  },
  {
    value: 'Android',
    label: 'Android',
  }
]


// ----------------------关键字 变量定义---------------------------
const vars = reactive({
name: "",
placeholder: "",
});

const deleteVars = (index: number) => {
  // splice() 方法可以在任意位置修改数组,并返回被删除的元素 （下标,个数）
ruleForm.desired_capabilities.splice(index, 1);
};

const onAddVars = () => {
// 保存起来
ruleForm.desired_capabilities.push({
  name: vars.name,
  placeholder: vars.placeholder,
});
// 置空
vars.name = "";
vars.placeholder = "";
};
</script>

<style>
/* 控制保存和取消按钮右对齐 */
.form-wrapper {
  margin-bottom: 20px;
  /* 根据需要调整间隔大小 */
  border-bottom: 1px solid #ccc;
  /* 添加横线，颜色和粗细可以根据需要调整 */
  display: flex;
  align-items: center;
  /* 垂直居中 */
  justify-content: space-between;
  /* 水平分布，使得两端元素靠边 */
}
</style>