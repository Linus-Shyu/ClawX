#!/bin/zsh
set -euo pipefail

# Example script: recreate five daily OpenClaw X posting jobs.
# Before running:
# 1. Install and configure OpenClaw
# 2. Sign in to X in the browser profile you want to use
# 3. Review and customize each prompt below

MSG_OPEN_SOURCE=$(cat <<'EOF'
Use the host browser profile named openclaw and publish exactly one original X post in English.
Topic: open source.
Goal: high engagement, credible builder voice, not spammy.
Requirements:
- 1 post only, publish it for real on X.
- Under 260 characters.
- Add 1 to 3 relevant hashtags.
- Sound sharp, current, and opinionated in a useful way.
- Avoid repeating ideas used recently in this session.
- Do not use emojis.
- If login, captcha, or manual confirmation is required, stop and report instead of guessing.
After posting, reply with the exact post text.
EOF
)

MSG_ENGINEERING=$(cat <<'EOF'
Use the host browser profile named openclaw and publish exactly one original X post in English.
Topic: software engineering and product development.
Goal: high engagement from developers and founders.
Requirements:
- 1 post only, publish it for real on X.
- Under 260 characters.
- Add 1 to 3 relevant hashtags.
- Prefer a concrete insight, tradeoff, or hard-won lesson.
- Avoid repeating ideas used recently in this session.
- Do not use emojis.
- If login, captcha, or manual confirmation is required, stop and report instead of guessing.
After posting, reply with the exact post text.
EOF
)

MSG_HACKATHON=$(cat <<'EOF'
Use the host browser profile named openclaw and publish exactly one original X post in English.
Topic: hackathons, shipping fast, demos, or founder energy.
Goal: high engagement from builders.
Requirements:
- 1 post only, publish it for real on X.
- Under 260 characters.
- Add 1 to 3 relevant hashtags.
- Make it feel practical and motivating, not cheesy.
- Avoid repeating ideas used recently in this session.
- Do not use emojis.
- If login, captcha, or manual confirmation is required, stop and report instead of guessing.
After posting, reply with the exact post text.
EOF
)

MSG_APPLE=$(cat <<'EOF'
Use the host browser profile named openclaw and publish exactly one original X post in English.
Topic: Apple products, Apple developer ecosystem, or product design decisions around Apple platforms.
Goal: high engagement from Apple-focused builders and tech audience.
Requirements:
- 1 post only, publish it for real on X.
- Under 260 characters.
- Add 1 to 3 relevant hashtags.
- Prefer a timely observation or strong product opinion.
- Avoid repeating ideas used recently in this session.
- Do not use emojis.
- If login, captcha, or manual confirmation is required, stop and report instead of guessing.
After posting, reply with the exact post text.
EOF
)

MSG_ENGAGEMENT=$(cat <<'EOF'
Use the host browser profile named openclaw and publish exactly one original X post in English.
Topic: pick the most promising angle among open source, software engineering, hackathons, or Apple products for evening engagement.
Goal: maximize replies and repost potential.
Requirements:
- 1 post only, publish it for real on X.
- Under 260 characters.
- Add 1 to 3 relevant hashtags.
- Prefer a punchy take, question, or contrarian insight that still feels credible.
- Avoid repeating ideas used recently in this session.
- Do not use emojis.
- If login, captcha, or manual confirmation is required, stop and report instead of guessing.
After posting, reply with the exact post text.
EOF
)

openclaw cron add \
  --name "x-open-source-morning" \
  --description "Daily X post about open source" \
  --cron "30 9 * * *" \
  --tz "America/New_York" \
  --agent "main" \
  --session "session:daily-x" \
  --session-key "daily-x-open-source" \
  --thinking low \
  --timeout-seconds 600 \
  --exact \
  --expect-final \
  --no-deliver \
  --light-context \
  --message "$MSG_OPEN_SOURCE"

openclaw cron add \
  --name "x-engineering-lunch" \
  --description "Daily X post about software engineering" \
  --cron "30 11 * * *" \
  --tz "America/New_York" \
  --agent "main" \
  --session "session:daily-x" \
  --session-key "daily-x-engineering" \
  --thinking low \
  --timeout-seconds 600 \
  --exact \
  --expect-final \
  --no-deliver \
  --light-context \
  --message "$MSG_ENGINEERING"

openclaw cron add \
  --name "x-hackathon-afternoon" \
  --description "Daily X post about hackathons and shipping fast" \
  --cron "0 14 * * *" \
  --tz "America/New_York" \
  --agent "main" \
  --session "session:daily-x" \
  --session-key "daily-x-hackathon" \
  --thinking low \
  --timeout-seconds 600 \
  --exact \
  --expect-final \
  --no-deliver \
  --light-context \
  --message "$MSG_HACKATHON"

openclaw cron add \
  --name "x-apple-evening" \
  --description "Daily X post about Apple products and ecosystem" \
  --cron "30 17 * * *" \
  --tz "America/New_York" \
  --agent "main" \
  --session "session:daily-x" \
  --session-key "daily-x-apple" \
  --thinking low \
  --timeout-seconds 600 \
  --exact \
  --expect-final \
  --no-deliver \
  --light-context \
  --message "$MSG_APPLE"

openclaw cron add \
  --name "x-engagement-night" \
  --description "Daily X post optimized for evening engagement" \
  --cron "0 20 * * *" \
  --tz "America/New_York" \
  --agent "main" \
  --session "session:daily-x" \
  --session-key "daily-x-engagement" \
  --thinking low \
  --timeout-seconds 600 \
  --exact \
  --expect-final \
  --no-deliver \
  --light-context \
  --message "$MSG_ENGAGEMENT"

echo "OpenClaw cron jobs created."
