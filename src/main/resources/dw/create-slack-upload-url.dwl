%dw 2.0
output application/x-www-form-urlencoded
---
{
  length: sizeOf(payload) as String,
  filename: "report.pdf"
}
