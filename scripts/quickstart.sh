#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="480"
SKILL_SLUG="ceo-first-90days-new-business"
REPO_URL="https://github.com/vbc-official/ceo-first-90days-new-business.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin pháp lý & Vốn điều lệ" "Ngành nghề kinh doanh, cơ cấu cổ đông/thành viên góp vốn, vốn điều lệ đăng ký và hạn chót góp đủ."
  printf '  - %s: %s\n' "Ngân sách khởi nghiệp (Runway)" "Tổng số tiền mặt khả dụng trong 6-12 tháng đầu và mức đốt tiền tối đa chấp nhận được."
  printf '  - %s: %s\n' "Sản phẩm/Dịch vụ & Khách hàng mục tiêu" "Giải pháp dự kiến bán, phân khúc khách hàng đầu tiên và mức giá thử nghiệm."
  printf '  - %s: %s\n' "Đội ngũ sáng lập & Nhân sự lõi" "Số lượng co-founder, vai trò từng người và những vị trí bắt buộc phải thuê ngoài/tuyển gấp."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Checklist thủ tục sau thành lập (Con dấu, Biển hiệu, Token, Bank, Thuế điện tử, Hóa đơn điện tử, BHXH)."
  printf '%s\n' "2. [ ] Bảng theo dõi tiến độ góp vốn 90 ngày và Sổ cái dòng tiền 13 tuần."
  printf '%s\n' "3. [ ] Bộ hợp đồng mẫu thương mại & lao động cơ bản."
  printf '%s\n' "4. [ ] Báo cáo tổng kết 90 ngày đầu (Doanh thu thực, số khách hàng trả tiền, Unit Economics và bài học MVP)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
