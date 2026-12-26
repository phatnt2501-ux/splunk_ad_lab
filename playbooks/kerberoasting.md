# Playbook: Kerberoasting

**Event ID:** 4769 (TicketEncryptionType 0x17)

## 1. Phân loại (Triage)
- Tài khoản nào yêu cầu vé, từ IP nào, cho dịch vụ nào?
- Đây có phải ứng dụng cũ chỉ hỗ trợ RC4 không?
- Tìm tiến trình bất thường trên máy nguồn (Sysmon Event 1).

Truy vấn hỗ trợ:

```spl
index=windows source="XmlWinEventLog:Security" EventCode=4769 IpAddress="*<IP>" | stats count BY ServiceName TicketEncryptionType
```

## 2. Ngăn chặn (Containment)
- Đổi mật khẩu tài khoản dịch vụ (25+ ký tự).
- Điều tra tài khoản và máy đã yêu cầu vé.

## 3. Phòng ngừa
- Dùng gMSA, chuyển sang AES, bỏ SPN không cần thiết.
- Lưu ý: kẻ tấn công cũng có thể roast vé AES, nên rule chỉ lọc 0x17 sẽ bỏ sót.
