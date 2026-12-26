# Splunk AD Threat Detection Lab

Home lab giám sát và phát hiện tấn công Active Directory bằng Splunk, Sysmon và Windows Security Log.

> **Trạng thái:** đã có cấu hình, script và rule; đang chờ kiểm thử trên lab. Kết quả sẽ được ghi ở bảng cuối trang.

## Kiến trúc

```mermaid
flowchart LR
    C[CLIENT01<br/>Windows 10<br/>Sysmon + UF] -- TCP 9997 --> S[SIEM<br/>Splunk Enterprise]
    D[DC01<br/>AD DS lab.local<br/>Sysmon + UF] -- TCP 9997 --> S
    C <-- Kerberos / NTLM --> D
    S --> A[Alerts + Dashboard]
```

## Detections

| Rule | MITRE ATT&CK | Xử lý sự cố |
|---|---|---|
| [Password Spraying](detections/01_password_spraying.spl) | T1110.003 | [playbook](playbooks/password-spraying.md) |
| [Brute Force on Single Account](detections/02_brute_force.spl) | T1110.001 | [playbook](playbooks/password-spraying.md) |
| [New User Account Created](detections/03_account_created.spl) | T1136.002 | [playbook](playbooks/account-manipulation.md) |
| [Member Added to Privileged Group](detections/04_privileged_group_change.spl) | T1098 | [playbook](playbooks/account-manipulation.md) |
| [Possible Kerberoasting (RC4 TGS)](detections/05_kerberoasting.spl) | T1558.003 | [playbook](playbooks/kerberoasting.md) |
| [Security Log Cleared](detections/06_log_cleared.spl) | T1070.001 | [playbook](playbooks/log-clearing.md) |
| [Attack Tool or Log Clearing Command](detections/07_suspicious_process.spl) | T1070.001 / T1558.003 | [playbook](playbooks/log-clearing.md) |

## Bắt đầu
1. [Dựng lab](docs/01-setup.md)
2. [Giả lập tấn công](docs/02-attack-simulation.md)
3. Mở app **AD Threat Detection Lab** để xem dashboard và alert.

## Cấu trúc
```
configs/      cấu hình Universal Forwarder
detections/   truy vấn SPL
docs/         hướng dẫn
playbooks/    quy trình xử lý sự cố
screenshots/  bằng chứng kiểm thử
scripts/      chuẩn bị lab và giả lập tấn công
splunk_app/   index, alert, dashboard
```

## Hạn chế
- Ngưỡng (5 tài khoản, 10 lần sai) dành cho lab, cần tinh chỉnh theo môi trường thật.
- Rule Kerberoasting chỉ bắt vé RC4, không bắt được roasting vé AES.
- Spray chậm (rải ngoài cửa sổ 5 phút) sẽ lọt.
- Alert chỉ hiện trong *Triggered Alerts*, chưa gửi email.

## Kết quả kiểm thử
| Kịch bản | Phát hiện được? | Ảnh | Ghi chú |
|---|---|---|---|
| Password spraying | Chưa kiểm thử | | |
| Brute force | Chưa kiểm thử | | |
| Tạo tài khoản / thêm Domain Admins | Chưa kiểm thử | | |
| Kerberoasting | Chưa kiểm thử | | |
| Xóa Security Log | Chưa kiểm thử | | |
