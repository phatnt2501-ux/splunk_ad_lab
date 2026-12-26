# Playbook: Xóa Security Log

**Event ID:** 1102, Sysmon 1

## 1. Phân loại (Triage)
- Ai xóa, lúc nào, trên máy nào?
- Xem sự kiện đã được đẩy về Splunk trước thời điểm xóa.
- Tìm lệnh wevtutil / Clear-EventLog và tiến trình cha.

Truy vấn hỗ trợ:

```spl
index=windows OR index=sysmon host="<host>" | sort 0 _time
```

## 2. Ngăn chặn (Containment)
- Cô lập máy, coi tài khoản thực hiện đã bị chiếm quyền.
- Giữ bản sao dữ liệu trên SIEM.

## 3. Phòng ngừa
- Đẩy log tập trung theo thời gian thực, hạn chế quyền quản trị.
