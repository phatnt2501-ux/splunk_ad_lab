# Playbook: Tạo tài khoản / thêm vào nhóm đặc quyền

**Event ID:** 4720, 4728, 4732, 4756

## 1. Phân loại (Triage)
- Ai thực hiện (SubjectUserName) và có yêu cầu thay đổi được duyệt không?
- Tài khoản thực hiện đăng nhập từ đâu trước đó?
- Tài khoản mới đã đăng nhập vào đâu?

Truy vấn hỗ trợ:

```spl
index=windows source="XmlWinEventLog:Security" EventCode=4624 TargetUserName="<account>" | table _time host IpAddress LogonType
```

## 2. Ngăn chặn (Containment)
- Gỡ khỏi nhóm đặc quyền, vô hiệu hóa (chưa xóa) tài khoản để giữ bằng chứng.
- Đặt lại mật khẩu tài khoản thực hiện thay đổi.

## 3. Phòng ngừa
- Giới hạn thành viên Domain Admins, áp dụng mô hình tiering.
