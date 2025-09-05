%dw 2.0
output application/x-www-form-urlencoded
---
{
  filename: "report.pdf",
  channel_id: vars.slackCommsRequest.channelId,
  channels: joinBy(vars.slackCommsRequest.channels, ","),
  thread_ts: vars.slackCommsRequest.threadId,
  initial_comment: "Here is the report you asked for.",
  files: write(
    [
      {
        id: vars.fileId,
        title: "result-report"
      }
    ],
    "application/json"
  )
}
