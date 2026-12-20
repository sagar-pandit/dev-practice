# Setup log: the author's laptop

This is the personal record of how the author set up one laptop. To set up your own computer, use [SETUP.md](../SETUP.md) instead.

The text below was moved here unchanged from the first version of `SETUP.md`. Its section numbers and issue letters refer to that version, which you can read with `git show 4e4561b:SETUP.md`. The last table on this page matches the old issue letters to the new IDs.

---

## Header

Started: 2026-12-20
Repo: `C:\dev\repo` (local), `https://github.com/sagar-pandit/dev-practice` (GitHub, private)
Status: All required tools installed. Git repo created and pushed. Next: sample .NET API and Angular app. Remaining work is in section 8.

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

## 8. Open items

- [x] All required tools installed and verified (sections 1 and 2).
- [x] Git repo initialized in `C:\dev\repo`, with `.gitignore` and the SQL script committed.
- [x] Private GitHub repo created and pushed.
- [x] Setup guides and line-ending rules committed.
- [x] Setup guides merged into `main` and pushed to GitHub.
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

## Azure account note (from section 1)

- Azure: `az login` appears to have been run once, and that account has no subscription. `azd` is not signed in. A subscription is needed before any deployment.

## Execution policy note (issue A, from section 5)

| ID | Symptom | Cause | Fix |
|----|---------|-------|-----|
| A | `npm : ... running scripts is disabled on this system` | Execution policy was `Undefined` everywhere, which falls back to `Restricted`. npm runs as `npm.ps1`. | Use PowerShell 7, where LocalMachine is already `RemoteSigned`. The CurrentUser change we tried never took effect. Windows PowerShell 5.1 still blocks npm. To allow it there, run `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned` in a 5.1 window. |

## Old issue letters and new IDs

Letters D, E, F, H, I, P, Q and S are in [SQL-SETUP.md](../SQL-SETUP.md).

| Old | New ID in SETUP.md | Issue |
|-----|--------------------|-------|
| A | T03 | Running scripts is disabled |
| B | T04 | Tool not recognized after install |
| C | T05 | Wrong PowerShell version |
| G | T21 | VS Code Restricted Mode |
| J | T07 | `url.parse()` warning |
| K | T06 | `code` not recognized |
| L | T15 | `Get-Command msedge` prints nothing |
| M | T18 | Git identity not set |
| N | T23 | No Azure subscriptions found |
| O | T24 | `crud.sql` lost its connection |
| R | T22 | Line-ending warning |
