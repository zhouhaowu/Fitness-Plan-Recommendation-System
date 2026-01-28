<template>
  <div class="exercises-view">
    <el-card>
      <template #header>
        <span>动作库</span>
      </template>

      <el-table :data="exercises" v-loading="loading" stripe>
        <el-table-column prop="name" label="动作名称" width="200" />
        <el-table-column prop="category" label="类别" width="120" />
        <el-table-column prop="targetMuscle" label="目标肌群" width="150" />
        <el-table-column label="难度" width="100">
          <template #default="{ row }">
            <el-progress :percentage="(row.difficulty * 100)" :color="getDifficultyColor(row.difficulty)" />
          </template>
        </el-table-column>
        <el-table-column prop="description" label="描述" show-overflow-tooltip />
        <el-table-column label="操作" width="150">
          <template #default="{ row }">
            <el-button type="primary" size="small" @click="viewDetail(row)">详情</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { exerciseService } from '@/services'
import { ElMessage } from 'element-plus'

const exercises = ref([])
const loading = ref(false)

const fetchExercises = async () => {
  loading.value = true
  try {
    const res = await exerciseService.getAllExercises()
    if (res.data.code === 200) {
      exercises.value = res.data.data
    }
  } catch (error) {
    ElMessage.error('获取动作列表失败')
  } finally {
    loading.value = false
  }
}

const getDifficultyColor = (difficulty) => {
  if (difficulty < 0.3) return '#67c23a'
  if (difficulty < 0.7) return '#e6a23c'
  return '#f56c6c'
}

const viewDetail = (exercise) => {
  ElMessage.info('动作详情: ' + exercise.name)
}

onMounted(() => {
  fetchExercises()
})
</script>

<style scoped>
.exercises-view {
  max-width: 1400px;
  margin: 0 auto;
}
</style>
