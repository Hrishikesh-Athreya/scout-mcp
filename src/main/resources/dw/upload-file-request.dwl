%dw 2.0
import * from dw::core::Binaries
output multipart/form-data
---
parts: {
  file: {
    headers: {
      "Content-Disposition": {
        name: "file",
        filename: vars.fileName
      },
      "Content-Type": "application/pdf"
    },
    content: fromBase64(payload.base64FileString as String)
  }
}
