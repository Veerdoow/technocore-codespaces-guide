#!/usr/bin/env bash
set -euo pipefail

echo "Cloning official Technocore DID starter..."
if [ ! -d "starter" ]; then
  git clone https://github.com/zunmax/technocore-did-starter.git starter
else
  echo "starter/ already exists, skipping clone"
fi

cd starter
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python technocore_agent.py --version
echo
echo "Setup done. Next:"
echo "  cd starter"
echo "  source .venv/bin/activate"
echo "  python technocore_agent.py init"