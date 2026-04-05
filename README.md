# 🧠 Antigravity Skills Collection

Bộ sưu tập Skills cho **Antigravity Agent** (Google Gemini CLI) — đã kiểm chứng thực chiến.

## Skills có sẵn

| Skill | Mô tả |
|---|---|
| **auto-skill-builder** | Meta-skill tổng: tự động tìm, đánh giá, cài đặt hoặc tự build skill mới. Hỗ trợ Skill Composition — kết hợp nhiều skill tạo app hoàn chỉnh từ 1 yêu cầu. |
| **wp-course-builder** | Tạo trang web khóa học WordPress: Google Auth, hệ thống bài học + video Drive bảo mật, VIP membership, khóa/mở bài, khuyến mãi. |

## 📥 Cài đặt

### Cách 1: Script tự động (khuyến nghị)

```bash
# Windows PowerShell
.\install.ps1

# Hoặc chạy thủ công
npx -y skills add https://github.com/duongtho001/auto-vibe-antigrivity --skill auto-skill-builder -g -a antigravity -y
npx -y skills add https://github.com/duongtho001/auto-vibe-antigrivity --skill wp-course-builder -g -a antigravity -y
```

### Cách 2: Copy thủ công

Copy thư mục skills vào:

```
Windows: C:\Users\{user}\.gemini\antigravity\skills\
macOS:   ~/.gemini/antigravity/skills/
```

## 🚀 Sử dụng

Sau khi cài đặt, mở Antigravity và nói:

```
"Tạo web khóa học WordPress"           → auto-skill-builder tự tìm wp-course-builder
"Tìm skill tối ưu React"               → auto-skill-builder tìm trên skills.sh
"Tạo app quản lý có auth và dashboard"  → Skill Composition: phân rã → resolve → build
```

## 📁 Cấu trúc

```
antigravity-skills/
├── README.md
├── install.ps1                    # Script cài tự động (Windows)
├── auto-skill-builder/
│   └── SKILL.md                   # Meta-skill tổng (693 dòng)
└── wp-course-builder/
    └── SKILL.md                   # WordPress course builder
```

## 👤 Author

**duongtho001** — Goveoai

## 📝 License

MIT
