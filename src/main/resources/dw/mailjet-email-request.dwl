%dw 2.0
output application/json
---
{
    Messages: [
        {
            From: {
                Email: "reports.cashly@proton.me",
                Name: "Cashly reports"
            },
            To: vars.commsRequest.recipients map (recipient) -> {
                Email: recipient,
                Name: "Report recepient"
            },
            TemplateID: 7278030,
            Attachments: [
                {
                    ContentType: "application/pdf",
                    Filename: "report.pdf",
                    Base64Content: payload
                }
            ]
        }
    ]
}