# Cursor Agent 使用指南

这个目录包含了5个角色的Agent配置文件，可以在Cursor中使用这些Agent来模拟团队协作，提高代码质量。

## Agent列表

1. **产品经理.cursorrules** - 负责需求管理、产品规划
2. **架构师.cursorrules** - 负责系统架构设计、技术规划
3. **技术负责人.cursorrules** - 负责技术方案、团队管理、Code Review
4. **开发工程师.cursorrules** - 负责编码实现、功能开发
5. **测试工程师.cursorrules** - 负责测试设计、质量保障

## 使用方法

### 方法一：在Cursor中切换Agent

1. 打开Cursor设置
2. 找到 `.cursorrules` 配置
3. 将对应角色的 `.cursorrules` 文件内容复制到项目根目录的 `.cursorrules` 文件中
4. 或者直接使用Cursor的Agent切换功能（如果支持）

### 方法二：按阶段使用不同Agent

根据开发任务的不同阶段，使用对应的Agent：

- **阶段一：需求分析与评审** → 使用 `产品经理.cursorrules`
- **阶段二：技术方案设计** → 使用 `架构师.cursorrules` 或 `技术负责人.cursorrules`
- **阶段三：开发实现** → 使用 `开发工程师.cursorrules` 或 `技术负责人.cursorrules`
- **阶段四：测试验证** → 使用 `测试工程师.cursorrules`

### 方法三：多Agent协作

1. 在需求评审阶段，先使用 `产品经理.cursorrules` 编写PRD
2. 然后切换到 `架构师.cursorrules` 进行架构评审
3. 再切换到 `技术负责人.cursorrules` 设计技术方案
4. 开发阶段使用 `开发工程师.cursorrules`
5. 测试阶段使用 `测试工程师.cursorrules`

## 工作流程

参考项目根目录的 `开发任务工作流程.txt` 文件，了解完整的4阶段工作流程。

## 最佳实践

1. **明确当前阶段**：根据开发任务所处的阶段，选择合适的Agent
2. **角色切换**：在不同阶段切换不同的Agent，确保每个阶段都有对应的专业视角
3. **Code Review**：在开发完成后，可以切换到 `技术负责人.cursorrules` 进行Code Review
4. **质量保障**：在测试阶段，使用 `测试工程师.cursorrules` 确保代码质量

## 注意事项

- 每个Agent都有明确的职责范围，使用时要符合当前阶段的需求
- 可以在同一个任务中切换多个Agent，模拟真实的团队协作
- Agent配置可以根据实际项目需求进行调整


