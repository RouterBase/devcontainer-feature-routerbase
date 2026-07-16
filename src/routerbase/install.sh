#!/usr/bin/env sh
set -eu

BASEURL="${BASEURL:-https://routerbase.com/v1}"
MODEL="${MODEL:-google/gemini-2.5-flash}"
OPENAICOMPATIBLE="${OPENAICOMPATIBLE:-true}"

mkdir -p /usr/local/share/routerbase

cat > /usr/local/share/routerbase/routerbase.env <<EOF
ROUTERBASE_BASE_URL=${BASEURL}
ROUTERBASE_MODEL=${MODEL}
EOF

if [ "$OPENAICOMPATIBLE" = "true" ]; then
  cat >> /usr/local/share/routerbase/routerbase.env <<EOF
OPENAI_BASE_URL=${BASEURL}
EOF
fi

cat > /etc/profile.d/routerbase.sh <<EOF
export ROUTERBASE_BASE_URL="${BASEURL}"
export ROUTERBASE_MODEL="${MODEL}"
EOF

if [ "$OPENAICOMPATIBLE" = "true" ]; then
  cat >> /etc/profile.d/routerbase.sh <<EOF
export OPENAI_BASE_URL="${BASEURL}"
EOF
fi

chmod 0644 /usr/local/share/routerbase/routerbase.env /etc/profile.d/routerbase.sh

echo "RouterBase configured for this dev container."
echo "Website: https://routerbase.com"
