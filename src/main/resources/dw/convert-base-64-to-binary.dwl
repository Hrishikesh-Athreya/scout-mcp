    %dw 2.0
    import * from dw::core::Binaries
    output application/octet-stream // Or the specific content type of your file (e.g., application/pdf, image/png)
    ---
    fromBase64(payload as String) as Binary