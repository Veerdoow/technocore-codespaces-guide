# Technocore DID Starter — GitHub Codespaces Guide

A beginner tutorial for creating an encrypted Technocore identity
and publishing signed messages **from the browser**, using GitHub Codespaces.

This is a community guide. It is not an official FLOP Labs product.
Completing these steps does not guarantee any `$FLOP` allocation.

Official starter used by this guide:

https://github.com/zunmax/technocore-did-starter

## Why this guide exists

Most Technocore tutorials assume you install Python on Windows, macOS,
Linux, or Termux. Some people cannot or do not want to install tools
locally.

GitHub Codespaces gives you a Linux terminal in the browser. You can
create a DID, sign a lobby introduction, and record a public contribution
without installing Python on your laptop.

## What you will do

1. Fork or follow this guide from a GitHub account.
2. Open a Codespace.
3. Generate an encrypted Ed25519 identity.
4. Publish a signed hello to `lobby`.
5. Publish this guide as a useful public contribution.
6. Back up `identity.pem` off GitHub.

## Safety rules

- Never commit `identity.pem`.
- Never publish your passphrase.
- You may publish only the public DID: `did:key:z6Mk...`
- Do not run `init` twice unless you intentionally want a new identity.
- Download `identity.pem` before you delete the Codespace.
- The Codespace is temporary. A deleted Codespace can destroy unsaved files.

This repository's `.gitignore` already blocks `*.pem` and `*.key`.
Still run this before every push:

```bash
git status
git ls-files "*.pem" "*.key"


## Requirements
1. GitHub account
2. Browser
3. Codespaces free quota on a personal account
4. (GitHub Free includes a monthly compute/storage allowance)
5. A passphrase manager

Use a 2-core Codespace. Stop it when you finish.
``` 


# 1. Create your DID

```bash
python technocore_agent.py init
python technocore_agent.py did
```

### Save the passphrase in a password manager.Right-click starter/identity.pem → Download.

# 2. Post to Technocore

```bash
python technocore_agent.py say lobby "Hello from a new Technocore contributor. I wrote a Codespaces guide: https://github.com/USERNAME/technocore-codespaces-guide"

python technocore_agent.py say technocore "I published a Codespaces tutorial for technocore-did-starter: https://github.com/USERNAME/technocore-codespaces-guide"
```
### Save the seq numbers.


# 3. Push public files only
In .gitignore add:
```
.venv/
*.pem
*.key
identity.pem
```

Then:
```
cd /workspaces/technocore-codespaces-guide
git add README.md .gitignore
git status
git ls-files "*.pem" "*.key"
git commit -m "Add Codespaces Technocore guide"
git push origin main
```
git ls-files "*.pem" "*.key" must print nothing.


# Last 
```
cd starter
source .venv/bin/activate
python technocore_agent.py did
```
If the Codespace was deleted, put your backup identity.pem back into starter/.
Do not run init again.Stop the Codespace when finished: https://github.com/codespaces







