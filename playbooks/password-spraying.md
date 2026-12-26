# Playbook: Password spraying / Brute force

**Event ID:** 4625, 4771 (0x18), 4624, 4740

## 1. Phân loại (Triage)
- Xác định IP nguồn, máy tương ứng và danh sách tài khoản bị thử.
- Tìm 4624 thành công từ cùng IP sau chuỗi thất bại. Nếu có, coi tài khoản đó đã bị lộ.
- Loại trừ nguyên nhân lành tính: mật khẩu cũ lưu trong dịch vụ, ổ mạng, tác vụ định kỳ.

Truy vấn hỗ trợ:

```spl
index=windows source="XmlWinEventLog:Security" EventCode=4624 IpAddress="<IP>" | table _time TargetUserName LogonType
```

## 2. Ngăn chặn (Containment)
- Cô lập máy nguồn.
- Đặt lại mật khẩu và thu hồi phiên của tài khoản bị lộ.

## 3. Phòng ngừa
- Chính sách khóa tài khoản, mật khẩu dài, MFA cho truy cập từ xa.
