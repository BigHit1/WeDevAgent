param(
    [Parameter(Mandatory=$true)]
    [int]$fromStage,
    
    [Parameter(Mandatory=$true)]
    [int]$toStage
)

# 角色映射表
$roleMap = @{
    0 = "开始"
    1 = "产品经理"
    2 = "技术负责人"
    3 = "开发工程师"
    4 = "测试工程师"
}

# Prompt映射表
$promptMap = @{
    "0,1" = "请新建一个cursor Agent，然后描述你的任务，描述完之后，加上这个Prompt：任务如上，请你开始分析。"
    "1,2" = "产品经理已经分析完任务的需求，请你分析相关技术方案，允许你分多次完成，每次按优先级分析一部分，直到全部完成。"
    "2,3" = "技术负责人已经分析完任务的技术方案，请你按照方案开发，允许你分多次完成，每次按优先级完成一部分功能，直到全部完成。"
    "3,4" = "开发工程师已经开发完成（或者修复bug完成），请你进行测试（或者回归测试），允许你分多次完成，每次按照优先级完成一部分，直到全部完成。"
    "4,3" = "测试工程师已经测试完成，请你按照优先级修复bug，实在修复不完可以不修复，允许你分多次完成，每次按照优先级完成一部分，直到全部完成。"
}

# 验证参数
if (-not $roleMap.ContainsKey($toStage)) {
    Write-Host "错误: toStage 参数无效。有效值: 0, 1, 2, 3, 4" -ForegroundColor Red
    exit 1
}

if ($toStage -eq 0) {
    Write-Host "错误: toStage 不能为 0（开始阶段）" -ForegroundColor Red
    exit 1
}

# 获取目标角色名称
$targetRole = $roleMap[$toStage]

# 1. 复制对应的 .cursorrules 文件
$sourceFile = "agents\$targetRole.cursorrules"
$targetFile = ".cursorrules"

if (-not (Test-Path $sourceFile)) {
    Write-Host "错误: 找不到文件 $sourceFile" -ForegroundColor Red
    exit 1
}

try {
    Copy-Item $sourceFile $targetFile -Force
    Write-Host "✅ 已切换到 $targetRole Agent" -ForegroundColor Green
} catch {
    Write-Host "错误: 复制文件失败 - $_" -ForegroundColor Red
    exit 1
}

# 2. 输出对应的 prompt
$promptKey = "$fromStage,$toStage"
if ($promptMap.ContainsKey($promptKey)) {
    $separator = "".PadRight(60, "=")
    Write-Host ""
    Write-Host $separator -ForegroundColor Cyan
    Write-Host "请复制以下 Prompt 到 Cursor:" -ForegroundColor Yellow
    Write-Host $separator -ForegroundColor Cyan
    Write-Host ""
    Write-Host $promptMap[$promptKey] -ForegroundColor White
    Write-Host ""
    Write-Host $separator -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "⚠️  警告: 未找到对应的 Prompt (fromStage=$fromStage, toStage=$toStage)" -ForegroundColor Yellow
    Write-Host "可用的转换组合:" -ForegroundColor Yellow
    foreach ($key in $promptMap.Keys) {
        Write-Host "  - $key" -ForegroundColor Gray
    }
}

