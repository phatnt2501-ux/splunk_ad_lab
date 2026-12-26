# Dựng lab

## Mạng
Dùng mạng Host-only/Internal, không mở lab ra Internet khi giả lập.

| Máy | Vai trò | IP | RAM gợi ý |
|---|---|---|---|
| DC01 | Windows Server, domain `lab.local` (NetBIOS `LAB`) | 192.168.56.5 | 4 GB |
| CLIENT01 | Windows 10, đã join domain | 192.168.56.20 | 4 GB |
| SIEM | Ubuntu + Splunk Enterprise | 192.168.56.10 | 8 GB |

DNS của CLIENT01 trỏ về DC01. Đồng bộ giờ giữa 3 máy (Kerberos yêu cầu lệch không quá 5 phút).

> Windows 10 đã hết hỗ trợ từ 10/2025. Trong lab cô lập vẫn dùng được; có thể thay bằng Windows 11 Enterprise bản đánh giá.

## Splunk server
1. Cài Splunk Enterprise. Bản dùng thử 60 ngày có alert. **Bản Free không có tính năng alert**, nên hãy chụp bằng chứng trong thời gian dùng thử hoặc xin Developer License.
2. Cài add-on từ Splunkbase: *Splunk Add-on for Microsoft Windows* và *Splunk Add-on for Sysmon* (cần để tách trường).
3. Cài app của repo (đã gồm index `windows`, `sysmon`):
   ```bash
   sudo cp -r splunk_app/ad_threat_detection /opt/splunk/etc/apps/
   sudo chown -R splunk:splunk /opt/splunk/etc/apps/ad_threat_detection   # nếu Splunk chạy bằng user splunk
   sudo /opt/splunk/bin/splunk enable listen 9997
   sudo /opt/splunk/bin/splunk restart
   ```

## DC01 và CLIENT01
1. Tải Sysmon (Microsoft Sysinternals) và cấu hình của [SwiftOnSecurity](https://github.com/SwiftOnSecurity/sysmon-config) hoặc [Olaf Hartong](https://github.com/olafhartong/sysmon-modular):
   ```powershell
   .\Sysmon64.exe -accepteula -i sysmonconfig.xml
   ```
2. Cài Splunk Universal Forwarder, chọn chạy bằng **Local System** (để đọc được kênh Sysmon).
3. Chép `configs/forwarder/*.conf` vào `etc\system\local\`, rồi `Restart-Service SplunkForwarder`.

## Chỉ trên DC01
```powershell
.\scripts\setup\Enable-AuditPolicy.ps1
.\scripts\setup\New-LabObjects.ps1
```
Nếu GPO ghi đè `auditpol`, hãy cấu hình Advanced Audit Policy trong *Default Domain Controllers Policy*.

Nếu script bị chặn: `Set-ExecutionPolicy -Scope Process Bypass`.

## Kiểm tra
```spl
index=windows OR index=sysmon | stats count BY host source
```

## Lỗi thường gặp
| Hiện tượng | Kiểm tra |
|---|---|
| Không có log | `Test-NetConnection 192.168.56.10 -Port 9997`, firewall, `splunkd.log` |
| Thiếu log Sysmon | Forwarder chưa chạy bằng Local System |
| Có log nhưng trường trống | Chưa cài add-on, hoặc thiếu `renderXml = true` |
| 4769 không có `0x17` | Kiểm tra `msDS-SupportedEncryptionTypes` của `svc_sql`, chạy `klist purge` |
