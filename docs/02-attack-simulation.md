# Giả lập tấn công

> Chỉ chạy trong lab của bạn. Script tự dừng nếu máy không thuộc `lab.local`. Snapshot VM trước khi chạy.

| # | Script (`scripts/attack-simulation/`) | Chạy trên | Sự kiện mong đợi | Alert |
|---|---|---|---|---|
| 1 | `1-PasswordSpray.ps1` | CLIENT01 | 4625 trên DC | Password Spraying |
| 2 | `2-Persistence.ps1` | DC01 | 4720, 4728 | New User, Privileged Group |
| 3 | `3-KerberosTicketRequest.ps1` | CLIENT01 | 4769, 0x17 | Kerberoasting |
| 4 | `4-ClearSecurityLog.ps1` | DC01 hoặc CLIENT01 | 1102, Sysmon 1 | Log Cleared, Suspicious Process |

- Spray qua Kerberos sẽ sinh **4771** thay vì 4625, nên rule bắt cả hai.
- Script 3 chỉ xin vé dịch vụ, đủ để kiểm thử phát hiện. Có thể thử thêm Rubeus hoặc Impacket.
- Rule brute force cần từ 10 lần sai trên một tài khoản trong 5 phút: chạy `net use` với cùng một user 12 lần.
- Alert chạy 5 phút một lần, chờ khoảng 6 đến 10 phút.
