#!/usr/bin/env python3
"""Python runner and input validator for ceo-first-90days-new-business."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "480",
  "slug": "ceo-first-90days-new-business",
  "title": "Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập",
  "description": "Cẩm nang hành động từng chặng 30-60-90 ngày cho nhà sáng lập/CEO sau khi nhận Giấy chứng nhận đăng ký doanh nghiệp: từ hoàn tất thủ tục pháp lý thuế ban đầu, thiết lập dòng tiền tối thiểu đến kiểm chứng khách hàng trả tiền đầu tiên.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin pháp lý & Vốn điều lệ",
      "detail": "Ngành nghề kinh doanh, cơ cấu cổ đông/thành viên góp vốn, vốn điều lệ đăng ký và hạn chót góp đủ."
    },
    {
      "field": "Ngân sách khởi nghiệp (Runway)",
      "detail": "Tổng số tiền mặt khả dụng trong 6-12 tháng đầu và mức đốt tiền tối đa chấp nhận được."
    },
    {
      "field": "Sản phẩm/Dịch vụ & Khách hàng mục tiêu",
      "detail": "Giải pháp dự kiến bán, phân khúc khách hàng đầu tiên và mức giá thử nghiệm."
    },
    {
      "field": "Đội ngũ sáng lập & Nhân sự lõi",
      "detail": "Số lượng co-founder, vai trò từng người và những vị trí bắt buộc phải thuê ngoài/tuyển gấp."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Ngày 1-15: Hoàn tất hạ tầng pháp lý - thuế - ngân hàng bắt buộc",
      "actions": [
        "Khắc dấu pháp nhân, treo biển hiệu công ty tại trụ sở, mua chữ ký số (Token) và mở tài khoản ngân hàng doanh nghiệp.",
        "Nộp tờ khai lệ phí môn bài (chú ý chính sách miễn lệ phí môn bài năm đầu thành lập nếu thuộc diện ưu đãi), đăng ký sử dụng hóa đơn điện tử và thông báo tài khoản thuế điện tử."
      ]
    },
    {
      "stepTitle": "Ngày 16-30: Thiết lập kỷ luật góp vốn và sổ sách dòng tiền",
      "actions": [
        "Mở sổ theo dõi tiến độ góp vốn của cổ đông/thành viên (bắt buộc chuyển khoản qua tài khoản công ty đối với doanh nghiệp góp vốn bằng tiền theo quy định và hoàn tất trong 90 ngày).",
        "Xây dựng bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow) và nguyên tắc kiểm soát chi tiêu tinh gọn (thuê ngoài kế toán, hạn chế chi phí cố định dài hạn)."
      ]
    },
    {
      "stepTitle": "Ngày 31-60: Đóng gói MVP và chinh phục 3-10 khách hàng trả tiền đầu tiên",
      "actions": [
        "Ra mắt phiên bản tối giản (MVP) hoặc gói dịch vụ thử nghiệm, tập trung bán hàng trực tiếp do chính CEO/Co-founder dẫn dắt.",
        "Thu thập phản hồi thực tế từ khách hàng trả tiền đầu tiên để tinh chỉnh sản phẩm, thông điệp bán hàng và cấu trúc giá."
      ]
    },
    {
      "stepTitle": "Ngày 61-75: Chuẩn hóa quy trình bán hàng, giao hàng và hợp đồng mẫu",
      "actions": [
        "Xây dựng bộ hợp đồng mẫu chuẩn (Hợp đồng dịch vụ/mua bán, NDA, Hợp đồng lao động/CTV) có rà soát pháp lý để bảo vệ doanh thu và tránh tranh chấp.",
        "Tài liệu hóa quy trình cốt lõi từ lúc tiếp nhận khách hàng đến khi bàn giao và thu tiền (Order-to-Cash)."
      ]
    },
    {
      "stepTitle": "Ngày 76-90: Rà soát mốc 90 ngày và chốt kế hoạch quý tiếp theo",
      "actions": [
        "Kiểm tra hoàn tất 100% nghĩa vụ góp vốn điều lệ đúng hạn 90 ngày (nếu chưa đủ phải làm thủ tục điều chỉnh giảm vốn theo luật để tránh bị phạt).",
        "Đánh giá chỉ số Unit Economics sơ bộ, mức độ hài lòng của khách hàng đầu tiên và lập OKR cho 90 ngày tiếp theo."
      ]
    }
  ],
  "rules": [
    "Hạn chót pháp lý tối thượng: 90 ngày kể từ ngày cấp ĐKDN phải góp đủ vốn điều lệ đã cam kết (Khoản 2 Điều 47 / Điều 75 / Điều 113 Luật Doanh nghiệp 2020).",
    "Công thức Runway = Tiền mặt hiện có / Mức đốt tiền ròng hàng tháng (Net Burn Rate); luôn duy trì cảnh báo nếu Runway < 6 tháng.",
    "Nguyên tắc 70/30 giai đoạn 90 ngày đầu: Dành ít nhất 70% thời gian của CEO cho khách hàng và bán hàng, tối đa 30% cho nội bộ và giấy tờ."
  ],
  "pitfalls": [
    "Quên góp vốn bằng chuyển khoản đúng hạn 90 ngày hoặc góp tiền mặt sai quy định dẫn đến rắc rối thuế và phạt hành chính.",
    "Chi quá nhiều tiền cho thuê văn phòng đẹp, thiết kế logo cầu kỳ, tuyển nhân sự cồng kềnh khi chưa có khách hàng trả tiền.",
    "Không khai thuế ban đầu hoặc không nộp tờ khai đúng hạn dù chưa phát sinh doanh thu, dẫn đến bị khóa mã số thuế."
  ],
  "checklist": [
    "Checklist thủ tục sau thành lập (Con dấu, Biển hiệu, Token, Bank, Thuế điện tử, Hóa đơn điện tử, BHXH).",
    "Bảng theo dõi tiến độ góp vốn 90 ngày và Sổ cái dòng tiền 13 tuần.",
    "Bộ hợp đồng mẫu thương mại & lao động cơ bản.",
    "Báo cáo tổng kết 90 ngày đầu (Doanh thu thực, số khách hàng trả tiền, Unit Economics và bài học MVP)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
