$ticket = Get-Content -Path .\support-ticket-001.md -Raw
$prompt = Get-Content -Path .\support-prompt.txt -Raw
$input = "$prompt`n$ticket"

Write-Host "Running OpenClaw support ticket agent..."
openclaw agent --local --message "$input" --model openai/gpt-5.5 --timeout 1200 > .\support-reply-001.md
Write-Host "Done. Reply written to support-reply-001.md"
