# Dev Environment Setup: Windows 11 Home (Personal Laptop)

General toolchain for .NET + Angular + Docker + Azure + VS Code.
SQL Server specifics (container, connection, CRUD, backup) are in `SQL-SETUP.md`.

Started: 2026-12-20
Repo: `C:\dev\repo` (local), `https://github.com/sagar-pandit/dev-practice` (GitHub, private)
Status: All required tools installed. Git repo created and pushed. Next: sample .NET API and Angular app. Remaining work is in section 8.

Never store passwords or tokens in this file or in the repo.

---

## 1. Required tools checklist

| # | Tool | Verified version | Check command | Install command |
|---|------|------------------|---------------|-----------------|
| 1 | PowerShell 7 | 7.7.1 | `$PSVersionTable.PSVersion` | `winget install --id Microsoft.PowerShell -e` |
| 2 | VS Code | 1.151.1 | `code --version` | `winget install --id Microsoft.VisualStudioCode -e` |
| 3 | .NET SDK 10 (LTS) | 10.0.405 | `dotnet --list-sdks` | `winget install --id Microsoft.DotNet.SDK.10 -e` |
| 4 | Node.js LTS (includes npm) | Node 26.15.1 / npm 11.21.3 | `node -v` and `npm -v` | `winget install --id OpenJS.NodeJS.LTS -e` |
| 5 | Git | 2.56.1 | `git --version` | `winget install --id Git.Git -e` |
| 6 | Angular CLI | 22.3.2 | `ng version` | `npm install -g @angular/cli` |
| 7 | WSL2 | Default version 2 | `wsl --status` | `wsl --install` (admin, restart required) |
| 8 | Docker Desktop | Desktop 4.103.0, Engine 29.10.2 | `docker version` | `winget install --id Docker.DockerDesktop -e` (then start it) |
| 9 | Docker Compose | v5.8.1 | `docker compose version` | Included with Docker Desktop |
| 10 | Microsoft Edge (debug browser for Angular) | Preinstalled | `Test-Path "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"` (returns `True`) | Preinstalled on Windows 11 |
| 11 | .NET HTTPS dev certificate | Trusted until 2027-12-20 | `dotnet dev-certs https --check --trust` | `dotnet dev-certs https --trust` (approve the Windows prompt) |
| 12 | EF Core CLI (`dotnet-ef`) | 11.0.1 | `dotnet ef --version` | `dotnet tool install --global dotnet-ef` |
| 13 | GitHub CLI (`gh`) | 2.108.0 | `gh --version` | `winget install --id GitHub.cli -e` |
| 14 | Git identity | Set | `git config --global --list` | `git config --global user.name "..."` and `git config --global user.email "..."` |
| 15 | Azure CLI (`az`) | 2.94.1 | `az version` | `winget install --id Microsoft.AzureCLI -e` |
| 16 | Azure Developer CLI (`azd`) | 1.41.0 | `azd version` | `winget install --id Microsoft.Azd -e` |

Notes:
- Node: winget installed the current LTS (26.x). Angular 22 works with it.
- `Get-Command msedge` returns nothing even though Edge is installed, because Edge isn't on PATH. Use the `Test-Path` check instead.
- `dotnet-ef` 11 runs on the .NET 10 SDK, and newer tools generally work with older EF Core projects. If it causes a problem, pin it: `dotnet tool update --global dotnet-ef --version "10.*" --allow-downgrade`.
- Azure: `az login` appears to have been run once, and that account has no subscription. `azd` is not signed in. A subscription is needed before any deployment.
- Run installs from PowerShell 7 or 5.1. Winget ships with Windows 11.
- After any install, open a NEW PowerShell window so PATH refreshes.

## 2. Check everything at once

Run in PowerShell 7 (`pwsh`):

```powershell
$PSVersionTable.PSVersion
dotnet --list-sdks
node -v
npm -v
git --version
ng version
code --version
Get-ExecutionPolicy -List
wsl --status
docker version
docker info --format "{{.OSType}} {{.ServerVersion}} {{.MemTotal}}"
docker compose version
dotnet dev-certs https --check --trust
dotnet ef --version
gh --version
git config --global --list
az version
azd version
code --list-extensions
```

Expected:
- PowerShell `7.7.1`, .NET `10.0.405`, Node `v26.15.1`, npm `11.x`, Git `2.56.x`, Angular CLI `22.x`.
- `Get-ExecutionPolicy -List` in PowerShell 7: LocalMachine `RemoteSigned`, so `npm` and `ng` work. Windows PowerShell 5.1 has its own policy and still blocks them.
- `wsl --status`: `Default Version: 2`.
- `docker info`: `linux <version> <memory in bytes>`. Memory should be at least `2147483648` (2 GB). The engine must be running.
- `docker compose version`: `v5.x` or newer.
- `dotnet dev-certs https --check --trust`: prints "A trusted certificate was found". Without `--trust`, it only checks that a certificate exists.
- `dotnet ef --version`: `11.x`.
- `gh --version`: `gh version 2.x`.
- `git config --global --list`: `user.name`, `user.email`, and `init.defaultbranch=main`.
- `az version` and `azd version`: print version numbers.
- `code --list-extensions`: includes the extensions in section 3.

## 3. VS Code extensions

```powershell
code --install-extension ms-dotnettools.csdevkit
code --install-extension ms-dotnettools.csharp
code --install-extension Angular.ng-template
code --install-extension ms-azuretools.vscode-docker
code --install-extension humao.rest-client
code --install-extension esbenp.prettier-vscode
code --install-extension dbaeumer.vscode-eslint
code --install-extension EditorConfig.EditorConfig
code --install-extension ms-azuretools.azure-dev
code --install-extension ms-azuretools.vscode-azureresourcegroups
code --install-extension ms-mssql.mssql
```

| Extension | Purpose | Status |
|-----------|---------|--------|
| C# Dev Kit (`ms-dotnettools.csdevkit`) | Solution Explorer and test runner, like Visual Studio | Installed v11.12.10 |
| C# (`ms-dotnettools.csharp`) | Language server and .NET debugger (auto-installed with Dev Kit) | Installed v11.10.7 |
| Angular Language Service (`Angular.ng-template`) | Angular template IntelliSense | Installed v22.3.0 |
| Docker (`ms-azuretools.vscode-docker`) | Containers, images, compose files | Installed v2.0.0 |
| REST Client (`humao.rest-client`) | Send HTTP requests from `.http` files | Installed v0.25.1 |
| Prettier (`esbenp.prettier-vscode`) | Auto-formatting for TypeScript, HTML, CSS, JSON | Installed v12.4.0 |
| ESLint (`dbaeumer.vscode-eslint`) | Inline code-quality errors. Does nothing until ESLint is added to the Angular project (`ng add angular-eslint`) | Installed v3.0.34 |
| EditorConfig (`EditorConfig.EditorConfig`) | Applies `.editorconfig` rules (indentation, line endings) across .NET and Angular files | Installed v0.18.2 |
| Azure Developer CLI (`ms-azuretools.azure-dev`) | `azd` support in VS Code | Installed v0.10.0 |
| Azure Account (`ms-vscode.azure-account`) | Retired by Microsoft, not needed. Azure Resources handles sign-in. | Installed v0.13.0, can be uninstalled |
| Azure Resources (`ms-azuretools.vscode-azureresourcegroups`) | Azure sign-in, and browsing subscriptions and resources in the sidebar | Installed v0.13.3 |
| SQL Server (mssql) (`ms-mssql.mssql`) | Connect to SQL Server, run .sql files | Installed v1.48.1. See `SQL-SETUP.md` |

Optional later: GitLens (`eamodio.gitlens`).
Skip for now: Azure Tools pack, Code Runner (conflicts with F5 debugging), Angular Essentials bundle, Thunder Client (REST Client covers it).
All are free for personal use.

## 4. Log of what we did (2026-12-20)

1. **Prerequisites:** installed PowerShell 7.7.1, .NET SDK 10.0.405, Node.js LTS 26.15.1, and Git 2.56.1 with winget. Installed Angular CLI 22.3.2 with npm. npm works in PowerShell 7 (see issue A).
2. **Docker and WSL2:** WSL default version is 2. The Docker Desktop engine answered on `linux`, Engine 29.10.2.
3. **Docker container settings:** set the SQL container to restart automatically (`unless-stopped`). Docker has 8.3 GB of memory.
4. **Extensions:** installed C# Dev Kit, C#, Angular Language Service, Docker, REST Client, Prettier, ESLint, EditorConfig, and the Azure extensions. The mssql extension is covered in `SQL-SETUP.md`.
5. **Browser for Angular debugging:** Edge is installed, confirmed with `Test-Path`.
6. **HTTPS certificate:** `dotnet dev-certs https --trust` succeeded.
7. **EF Core CLI:** `dotnet-ef` 11.0.1 installed.
8. **GitHub CLI:** `gh` 2.108.0 installed. Signed in with `gh auth login` (browser flow). `gh auth setup-git` run.
9. **Docker Compose:** v5.8.1 confirmed.
10. **Git identity:** set `user.name`, `user.email`, and `init.defaultBranch`.
11. **Workspace trust:** trusted `C:\dev\sql-practice`, the original folder, which is now empty. Trust for `C:\dev\repo` still needs checking.
12. **Azure tools:** installed Azure CLI 2.94.1 and azd 1.41.0. Verified both. Nothing deployed.
13. **Git repo:** created `C:\dev\repo` with `git init`. Added `.gitignore` (commit `914c5d2`). Moved `crud.sql` to `C:\dev\repo\db\` and committed it (commit `436fff7`).
14. **GitHub:** created private repo `sagar-pandit/dev-practice`. Added it as `origin` and pushed `main`.
15. **Line endings:** added `.gitattributes` and `.editorconfig` so every text file uses LF. Converted `.gitignore` and `db/crud.sql` from CRLF to LF (see issue R).

## 5. Issues and fixes

| ID | Symptom | Cause | Fix |
|----|---------|-------|-----|
| A | `npm : ... running scripts is disabled on this system` | Execution policy was `Undefined` everywhere, which falls back to `Restricted`. npm runs as `npm.ps1`. | Use PowerShell 7, where LocalMachine is already `RemoteSigned`. The CurrentUser change we tried never took effect. Windows PowerShell 5.1 still blocks npm. To allow it there, run `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned` in a 5.1 window. |
| B | `dotnet`, `node`, `git` not recognized right after install | The open window had the old PATH | Close and open a new window. |
| C | Checks ran in Windows PowerShell 5.1 by mistake | 5.1 is the default on Windows | Use PowerShell 7 (`pwsh`). Ignore the ISE and x86 entries. |
| G | VS Code "Restricted Mode" banner | Workspace trust | Trust your project folder, then restart VS Code. Debugging and tasks are blocked in Restricted Mode. |
| J | `url.parse()` DeprecationWarning during extension install | VS Code's installer uses an old Node API | Harmless. Ignore. |
| K | `code` not recognized in a new terminal | VS Code CLI not on PATH | Open a new terminal first. If it still fails, run the VS Code installer again and tick **Add to PATH**. |
| L | `Get-Command msedge` prints nothing | Edge is not on PATH | Use `Test-Path` on the full path of `msedge.exe`. |
| M | `git config --global user.name` prints nothing | Identity never set | Set `user.name` and `user.email` with your own details. |
| N | "No subscriptions found" after an Azure sign-in | Probably `az login`, using an account with no Azure subscription | Harmless for local work. Create a subscription before the Azure step, and check its cost terms first. |
| O | `crud.sql` lost its connection after moving the file | Connections are tied to the file path | Reconnect from the status bar. |
| R | `LF will be replaced by CRLF` warning from Git | Git for Windows sets `core.autocrlf=true`, which expects CRLF on disk, but some files used LF | Added `.gitattributes` and `.editorconfig` (section 6). If a tool generates CRLF files, Git may print `CRLF will be replaced by LF`. That is harmless. |

## 6. Git

Repo location: `C:\dev\repo`. Remote: `origin` at `https://github.com/sagar-pandit/dev-practice.git`. Branch: `main`.

Files in the repo:
- `.gitignore`: keeps secrets and build output out of Git
- `.gitattributes`: makes Git use LF line endings
- `.editorconfig`: makes VS Code save files with LF (needs the EditorConfig extension)
- `SETUP.md` and `SQL-SETUP.md`: these guides
- `db/crud.sql`: the sample SQL script

Keep this file and `SQL-SETUP.md` at the repo root.

First-time setup on a new laptop (sign in through the browser, then let Git use that sign-in):

```powershell
gh auth login
gh auth setup-git
```

`.gitignore` contents:

```
# secrets: never commit
.env
.env.*
*.pfx
*.user
secrets.json

# .NET build output
bin/
obj/
.vs/

# Angular / Node
node_modules/
dist/
.angular/

# Logs and OS junk
*.log
Thumbs.db
.DS_Store
```

Do not ignore `.vscode/`. `launch.json` and `tasks.json` should be committed.

`.gitattributes` contents:

```
# Use LF line endings for all text files, in Git and on disk
* text=auto eol=lf
```

`.editorconfig` contents:

```
root = true

# Match .gitattributes: save files with LF line endings
[*]
end_of_line = lf
```

To check line endings, run `git ls-files --eol`. Every text file should show `i/lf` and `w/lf`.

Commands for normal work:

```powershell
cd C:\dev\repo
git status
git add <file>
git commit -m "docs: update setup guide"
git push
```

Practices:
- Update this file at the end of each step. Use commit messages like `docs: log step X`.
- Never put passwords, tokens, or connection strings with passwords in any file or commit message.
- Check `git status` before each commit. It must not list `.env` or password files.
- For app secrets later, use .NET User Secrets (`dotnet user-secrets`). They stay outside the repo.

## 7. Rebuild on a new laptop

The row numbers are from the table in section 1.

1. Install PowerShell 7, VS Code, the .NET SDK, Node.js, Git, GitHub CLI, Azure CLI and azd (rows 1 to 5, 13, 15 and 16).
2. Close the window and open a new **PowerShell 7** window. `npm` and `dotnet` are not available until you do.
3. Install the Angular CLI and `dotnet-ef`, and trust the HTTPS certificate (rows 6, 11 and 12).
4. Install WSL2 from an administrator window, then restart Windows (row 7).
5. Install Docker Desktop and start it (row 8). Turn on "Start Docker Desktop when you sign in to your computer" under Settings > General.
6. Set the Git identity (row 14) and sign in to GitHub (section 6).
7. Install the extensions in section 3.
8. Open a new PowerShell 7 window and run the check block in section 2.
9. Clone the repo:
   ```powershell
   git clone https://github.com/sagar-pandit/dev-practice.git C:\dev\repo
   ```
10. Open `C:\dev\repo` in VS Code and trust the folder.
11. Follow `SQL-SETUP.md` to create the SQL Server container. The database itself is not in Git, so run `db/crud.sql` or restore a backup.

## 8. Open items

- [x] All required tools installed and verified (sections 1 and 2).
- [x] Git repo initialized in `C:\dev\repo`, with `.gitignore` and the SQL script committed.
- [x] Private GitHub repo created and pushed.
- [x] Setup guides and line-ending rules committed.
- [ ] Merge `docs/setup-guides` into `main` and push to GitHub.
- [ ] Check that `C:\dev\repo` is trusted in VS Code.
- [ ] Turn on "Start Docker Desktop when you sign in to your computer", so the SQL container comes back after a reboot.
- [ ] Recreate the SQL container so its port is limited to this laptop (`SQL-SETUP.md`, issue S).
- [ ] Test the SQL backup and restore (see `SQL-SETUP.md`).
- [ ] Create the sample .NET Web API (`dotnet new webapi`).
- [ ] Create the Angular app (`ng new`), then add ESLint to it (`ng add angular-eslint`).
- [ ] Write `.vscode/launch.json` (compound: API + browser debug) and `.vscode/tasks.json`.
- [ ] Debugging exercise: breakpoints in the controller and the component.
- [ ] Azure step, when you're ready: create a subscription, `az login`, `azd auth login`, decide Azure SQL vs. container, and install Bicep (`az bicep install`). No deploy until you confirm.
- [ ] Optional: uninstall the retired Azure Account extension (`code --uninstall-extension ms-vscode.azure-account`).
- [ ] Optional: GitLens.
