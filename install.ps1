# Antigravity Skills Installer
# Cài đặt tất cả skills vào Antigravity Agent

$SKILLS_DIR = "$env:USERPROFILE\.gemini\antigravity\skills"
$SOURCE_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "🧠 Antigravity Skills Installer" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Tạo thư mục nếu chưa có
if (-not (Test-Path $SKILLS_DIR)) {
    New-Item -Path $SKILLS_DIR -ItemType Directory -Force | Out-Null
    Write-Host "📁 Đã tạo thư mục: $SKILLS_DIR" -ForegroundColor Yellow
}

# Copy từng skill
$skills = @("auto-skill-builder", "wp-course-builder")

foreach ($skill in $skills) {
    $src = Join-Path $SOURCE_DIR $skill
    $dst = Join-Path $SKILLS_DIR $skill
    
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $dst -Recurse -Force
        Write-Host "✅ Đã cài: $skill" -ForegroundColor Green
    } else {
        Write-Host "❌ Không tìm thấy: $src" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "🎉 Hoàn tất! Skills đã sẵn sàng sử dụng." -ForegroundColor Green
Write-Host "📍 Vị trí: $SKILLS_DIR" -ForegroundColor Gray
Write-Host ""
Write-Host "Mở Antigravity và nói:" -ForegroundColor White
Write-Host '  "Tạo web khóa học WordPress"' -ForegroundColor Yellow
Write-Host '  "Tìm skill tối ưu React"' -ForegroundColor Yellow
