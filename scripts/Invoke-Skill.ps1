<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-first-90days-new-business.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-first-90days-new-business'
)

$ErrorActionPreference = 'Stop'
$SkillId = '480'
$SkillSlug = 'ceo-first-90days-new-business'
$RepoUrl = 'https://github.com/vbc-official/ceo-first-90days-new-business.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin pháp lý & Vốn điều lệ'; Detail = 'Ngành nghề kinh doanh, cơ cấu cổ đông/thành viên góp vốn, vốn điều lệ đăng ký và hạn chót góp đủ.' },
    @{ Field = 'Ngân sách khởi nghiệp (Runway)'; Detail = 'Tổng số tiền mặt khả dụng trong 6-12 tháng đầu và mức đốt tiền tối đa chấp nhận được.' },
    @{ Field = 'Sản phẩm/Dịch vụ & Khách hàng mục tiêu'; Detail = 'Giải pháp dự kiến bán, phân khúc khách hàng đầu tiên và mức giá thử nghiệm.' },
    @{ Field = 'Đội ngũ sáng lập & Nhân sự lõi'; Detail = 'Số lượng co-founder, vai trò từng người và những vị trí bắt buộc phải thuê ngoài/tuyển gấp.' }
)
$Checklist = @(
    'Checklist thủ tục sau thành lập (Con dấu, Biển hiệu, Token, Bank, Thuế điện tử, Hóa đơn điện tử, BHXH).',
    'Bảng theo dõi tiến độ góp vốn 90 ngày và Sổ cái dòng tiền 13 tuần.',
    'Bộ hợp đồng mẫu thương mại & lao động cơ bản.',
    'Báo cáo tổng kết 90 ngày đầu (Doanh thu thực, số khách hàng trả tiền, Unit Economics và bài học MVP).'
)

$WorkflowSteps = @(
    @{ Step = 'Ngày 1-15: Hoàn tất hạ tầng pháp lý - thuế - ngân hàng bắt buộc'; Actions = @('Khắc dấu pháp nhân, treo biển hiệu công ty tại trụ sở, mua chữ ký số (Token) và mở tài khoản ngân hàng doanh nghiệp.', 'Nộp tờ khai lệ phí môn bài (chú ý chính sách miễn lệ phí môn bài năm đầu thành lập nếu thuộc diện ưu đãi), đăng ký sử dụng hóa đơn điện tử và thông báo tài khoản thuế điện tử.') },
    @{ Step = 'Ngày 16-30: Thiết lập kỷ luật góp vốn và sổ sách dòng tiền'; Actions = @('Mở sổ theo dõi tiến độ góp vốn của cổ đông/thành viên (bắt buộc chuyển khoản qua tài khoản công ty đối với doanh nghiệp góp vốn bằng tiền theo quy định và hoàn tất trong 90 ngày).', 'Xây dựng bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow) và nguyên tắc kiểm soát chi tiêu tinh gọn (thuê ngoài kế toán, hạn chế chi phí cố định dài hạn).') },
    @{ Step = 'Ngày 31-60: Đóng gói MVP và chinh phục 3-10 khách hàng trả tiền đầu tiên'; Actions = @('Ra mắt phiên bản tối giản (MVP) hoặc gói dịch vụ thử nghiệm, tập trung bán hàng trực tiếp do chính CEO/Co-founder dẫn dắt.', 'Thu thập phản hồi thực tế từ khách hàng trả tiền đầu tiên để tinh chỉnh sản phẩm, thông điệp bán hàng và cấu trúc giá.') },
    @{ Step = 'Ngày 61-75: Chuẩn hóa quy trình bán hàng, giao hàng và hợp đồng mẫu'; Actions = @('Xây dựng bộ hợp đồng mẫu chuẩn (Hợp đồng dịch vụ/mua bán, NDA, Hợp đồng lao động/CTV) có rà soát pháp lý để bảo vệ doanh thu và tránh tranh chấp.', 'Tài liệu hóa quy trình cốt lõi từ lúc tiếp nhận khách hàng đến khi bàn giao và thu tiền (Order-to-Cash).') },
    @{ Step = 'Ngày 76-90: Rà soát mốc 90 ngày và chốt kế hoạch quý tiếp theo'; Actions = @('Kiểm tra hoàn tất 100% nghĩa vụ góp vốn điều lệ đúng hạn 90 ngày (nếu chưa đủ phải làm thủ tục điều chỉnh giảm vốn theo luật để tránh bị phạt).', 'Đánh giá chỉ số Unit Economics sơ bộ, mức độ hài lòng của khách hàng đầu tiên và lập OKR cho 90 ngày tiếp theo.') }
)
$Rules = @(
    'Hạn chót pháp lý tối thượng: 90 ngày kể từ ngày cấp ĐKDN phải góp đủ vốn điều lệ đã cam kết (Khoản 2 Điều 47 / Điều 75 / Điều 113 Luật Doanh nghiệp 2020).',
    'Công thức Runway = Tiền mặt hiện có / Mức đốt tiền ròng hàng tháng (Net Burn Rate); luôn duy trì cảnh báo nếu Runway < 6 tháng.',
    'Nguyên tắc 70/30 giai đoạn 90 ngày đầu: Dành ít nhất 70% thời gian của CEO cho khách hàng và bán hàng, tối đa 30% cho nội bộ và giấy tờ.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lộ trình 90 ngày đầu tiên vận hành doanh nghiệp mới thành lập'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
