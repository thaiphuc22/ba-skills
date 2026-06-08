# BA Skills — Bộ kỹ năng Business Analyst chuẩn IIBA/BABOK v3

Bộ **Claude Code Skills** dành cho công tác Business Analyst: viết tài liệu nghiệp vụ,
review yêu cầu, sinh user story / acceptance criteria, extract business rules, dựng
traceability matrix — tất cả theo chuẩn **IIBA BABOK v3**.

Repo này được đóng gói để **cài đặt nhanh vào bất kỳ dự án nào** dùng Claude Code.

---

## 📦 Nội dung

### Skill chính (workflow đầy đủ)
| Skill | Chức năng |
|-------|-----------|
| **ba-doc-write** | Sinh BRD / FRD / SRS / User Story / Use Case (BACCM, MoSCoW, Given-When-Then) |
| **ba-doc-review** | Review tài liệu nghiệp vụ — phát hiện gap, ambiguity, INVEST violation, traceability |
| **babok-assistant** | BA coach & router — phân loại intent, điều hướng sang skill phù hợp, tư vấn BABOK |

### Skill atomic (chuyên biệt, nhỏ gọn)
| Skill | Chức năng |
|-------|-----------|
| **skill-user-story-generator** | Sinh User Story chuẩn INVEST từ requirements |
| **skill-ac-generator** | Sinh Acceptance Criteria testable (Given-When-Then + negative + edge cases) |
| **skill-br-extractor** | Extract & normalize Business Rules + decision table |
| **skill-requirement-extractor** | Extract requirements từ transcript / meeting / email |
| **skill-traceability-builder** | Dựng Requirements Traceability Matrix (RTM), detect orphan |

### Kho tri thức
- **babok-knowledge/** — knowledge areas, techniques, tasks, artifacts của BABOK v3 (dùng tham chiếu chung).

---

## 🚀 Cài đặt vào một dự án

Skill của Claude Code được nạp từ thư mục `.claude/skills/` của dự án.
Chạy installer để copy các skill vào đó.

### Windows (PowerShell)
```powershell
# Tại thư mục gốc của dự án đích:
git clone https://github.com/thaiphuc22/ba-skills.git
.\ba-skills\install.ps1            # cài vào .claude/skills của thư mục hiện tại
# hoặc chỉ định dự án đích:
.\ba-skills\install.ps1 -Target "C:\path\to\project"
```

### macOS / Linux (bash)
```bash
git clone https://github.com/thaiphuc22/ba-skills.git
./ba-skills/install.sh             # cài vào .claude/skills của thư mục hiện tại
./ba-skills/install.sh /path/to/project
```

### Cài đặt thủ công
Chỉ cần copy thư mục skill mong muốn từ `skills/` vào `.claude/skills/` của dự án:
```
your-project/.claude/skills/ba-doc-write/
your-project/.claude/skills/ba-doc-review/
...
```

---

## 🧩 Cấu trúc repo
```
ba-skills/
├── README.md
├── install.ps1            # installer Windows
├── install.sh            # installer macOS/Linux
├── skills/               # 8 skill BA (mỗi folder = 1 skill có SKILL.md)
│   ├── ba-doc-write/
│   ├── ba-doc-review/
│   ├── babok-assistant/
│   ├── skill-user-story-generator/
│   ├── skill-ac-generator/
│   ├── skill-br-extractor/
│   ├── skill-requirement-extractor/
│   └── skill-traceability-builder/
└── babok-knowledge/      # kho tri thức BABOK v3 dùng chung
```

---

## ✅ Cách dùng sau khi cài
Mở dự án bằng Claude Code và gọi tự nhiên bằng tiếng Việt, ví dụ:
- "viết BRD cho dự án X" → `ba-doc-write`
- "review SRS này" → `ba-doc-review`
- "tư vấn BA giúp anh" → `babok-assistant`
- "sinh user story từ requirement" → `skill-user-story-generator`

Claude tự động kích hoạt skill phù hợp dựa trên mô tả trong từng `SKILL.md`.
