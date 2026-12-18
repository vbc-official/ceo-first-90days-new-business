import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
