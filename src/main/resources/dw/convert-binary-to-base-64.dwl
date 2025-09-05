%dw 2.0
import * from dw::core::Binaries
output text/plain
---
toBase64(payload as Binary)