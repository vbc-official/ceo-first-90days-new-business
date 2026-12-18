# Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-first-90days-new-business` | **Giấy phép:** MIT

Cẩm nang hành động từng chặng 30-60-90 ngày cho nhà sáng lập/CEO sau khi nhận Giấy chứng nhận đăng ký doanh nghiệp: từ hoàn tất thủ tục pháp lý thuế ban đầu, thiết lập dòng tiền tối thiểu đến kiểm chứng khách hàng trả tiền đầu tiên.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp vừa mới nhận Giấy chứng nhận đăng ký doanh nghiệp (ĐKDN) hoặc mới bổ nhiệm CEO điều hành giai đoạn khởi sự (Day 0).
- Nhà sáng lập có chuyên môn kỹ thuật/sản phẩm nhưng chưa có kinh nghiệm sắp xếp thứ tự ưu tiên pháp lý, tài chính và bán hàng trong 3 tháng đầu.
- Cần tránh lãng phí vốn hạt giống vào chi phí cố định cồng kềnh trước khi có dòng tiền thực.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-first-90days-new-business` để thực hiện: Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp 2020 (thời hạn góp vốn điều lệ 90 ngày kể từ ngày cấp Giấy chứng nhận ĐKDN, quản trị nội bộ).
- Luật Quản lý thuế 2019 và Nghị định 123/2020/NĐ-CP (khai thuế ban đầu, chữ ký số, tài khoản ngân hàng, hóa đơn điện tử).
- Phương pháp Khởi nghiệp tinh gọn (Lean Startup - Eric Ries) về kiểm chứng giả thuyết thị trường bằng MVP.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin pháp lý & Vốn điều lệ** | Ngành nghề kinh doanh, cơ cấu cổ đông/thành viên góp vốn, vốn điều lệ đăng ký và hạn chót góp đủ. |
| **Ngân sách khởi nghiệp (Runway)** | Tổng số tiền mặt khả dụng trong 6-12 tháng đầu và mức đốt tiền tối đa chấp nhận được. |
| **Sản phẩm/Dịch vụ & Khách hàng mục tiêu** | Giải pháp dự kiến bán, phân khúc khách hàng đầu tiên và mức giá thử nghiệm. |
| **Đội ngũ sáng lập & Nhân sự lõi** | Số lượng co-founder, vai trò từng người và những vị trí bắt buộc phải thuê ngoài/tuyển gấp. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin pháp lý & Vốn điều lệ": "<Ngành nghề kinh doanh, cơ cấu cổ đông/thành viên>",
  "Ngân sách khởi nghiệp (Runway)": "<Tổng số tiền mặt khả dụng trong 6-12 tháng đầu v>",
  "Sản phẩm/Dịch vụ & Khách hàng mục tiêu": "<Giải pháp dự kiến bán, phân khúc khách hàng đầu >",
  "Đội ngũ sáng lập & Nhân sự lõi": "<Số lượng co-founder, vai trò từng người và những>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Ngày 1-15: Hoàn tất hạ tầng pháp lý - thuế - ngân hàng bắt buộc
  - Khắc dấu pháp nhân, treo biển hiệu công ty tại trụ sở, mua chữ ký số (Token) và mở tài khoản ngân hàng doanh nghiệp.
  - Nộp tờ khai lệ phí môn bài (chú ý chính sách miễn lệ phí môn bài năm đầu thành lập nếu thuộc diện ưu đãi), đăng ký sử dụng hóa đơn điện tử và thông báo tài khoản thuế điện tử.

### Bước 2: Ngày 16-30: Thiết lập kỷ luật góp vốn và sổ sách dòng tiền
  - Mở sổ theo dõi tiến độ góp vốn của cổ đông/thành viên (bắt buộc chuyển khoản qua tài khoản công ty đối với doanh nghiệp góp vốn bằng tiền theo quy định và hoàn tất trong 90 ngày).
  - Xây dựng bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow) và nguyên tắc kiểm soát chi tiêu tinh gọn (thuê ngoài kế toán, hạn chế chi phí cố định dài hạn).

### Bước 3: Ngày 31-60: Đóng gói MVP và chinh phục 3-10 khách hàng trả tiền đầu tiên
  - Ra mắt phiên bản tối giản (MVP) hoặc gói dịch vụ thử nghiệm, tập trung bán hàng trực tiếp do chính CEO/Co-founder dẫn dắt.
  - Thu thập phản hồi thực tế từ khách hàng trả tiền đầu tiên để tinh chỉnh sản phẩm, thông điệp bán hàng và cấu trúc giá.

### Bước 4: Ngày 61-75: Chuẩn hóa quy trình bán hàng, giao hàng và hợp đồng mẫu
  - Xây dựng bộ hợp đồng mẫu chuẩn (Hợp đồng dịch vụ/mua bán, NDA, Hợp đồng lao động/CTV) có rà soát pháp lý để bảo vệ doanh thu và tránh tranh chấp.
  - Tài liệu hóa quy trình cốt lõi từ lúc tiếp nhận khách hàng đến khi bàn giao và thu tiền (Order-to-Cash).

### Bước 5: Ngày 76-90: Rà soát mốc 90 ngày và chốt kế hoạch quý tiếp theo
  - Kiểm tra hoàn tất 100% nghĩa vụ góp vốn điều lệ đúng hạn 90 ngày (nếu chưa đủ phải làm thủ tục điều chỉnh giảm vốn theo luật để tránh bị phạt).
  - Đánh giá chỉ số Unit Economics sơ bộ, mức độ hài lòng của khách hàng đầu tiên và lập OKR cho 90 ngày tiếp theo.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Hạn chót pháp lý tối thượng: 90 ngày kể từ ngày cấp ĐKDN phải góp đủ vốn điều lệ đã cam kết (Khoản 2 Điều 47 / Điều 75 / Điều 113 Luật Doanh nghiệp 2020).
- Công thức Runway = Tiền mặt hiện có / Mức đốt tiền ròng hàng tháng (Net Burn Rate); luôn duy trì cảnh báo nếu Runway < 6 tháng.
- Nguyên tắc 70/30 giai đoạn 90 ngày đầu: Dành ít nhất 70% thời gian của CEO cho khách hàng và bán hàng, tối đa 30% cho nội bộ và giấy tờ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Quên góp vốn bằng chuyển khoản đúng hạn 90 ngày hoặc góp tiền mặt sai quy định dẫn đến rắc rối thuế và phạt hành chính.
- [!] Chi quá nhiều tiền cho thuê văn phòng đẹp, thiết kế logo cầu kỳ, tuyển nhân sự cồng kềnh khi chưa có khách hàng trả tiền.
- [!] Không khai thuế ban đầu hoặc không nộp tờ khai đúng hạn dù chưa phát sinh doanh thu, dẫn đến bị khóa mã số thuế.

### Checklist đầu ra bắt buộc
- [ ] Checklist thủ tục sau thành lập (Con dấu, Biển hiệu, Token, Bank, Thuế điện tử, Hóa đơn điện tử, BHXH).
- [ ] Bảng theo dõi tiến độ góp vốn 90 ngày và Sổ cái dòng tiền 13 tuần.
- [ ] Bộ hợp đồng mẫu thương mại & lao động cơ bản.
- [ ] Báo cáo tổng kết 90 ngày đầu (Doanh thu thực, số khách hàng trả tiền, Unit Economics và bài học MVP).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-first-90days-new-business.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-first-90days-new-business` (Windows) hoặc `~/.gemini/config/plugins/ceo-first-90days-new-business` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-first-90days-new-business/` vào `.agents/skills/ceo-first-90days-new-business` hoặc `.claude/skills/ceo-first-90days-new-business`.

### Cấu trúc tệp trong Repository
```text
ceo-first-90days-new-business/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-first-90days-new-business/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
