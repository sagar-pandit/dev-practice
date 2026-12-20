# Set up your Windows computer for this project

**Who it's for:** anyone with a Windows 11 computer, including people who have never used a terminal, Git or GitHub.<br>
**How long it takes:** about 2 to 3 hours, including downloads and one or two restarts. Slow internet adds more.<br>
**What you'll have at the end:** every tool needed to build and run a .NET API, an Angular website and a SQL Server database, plus your own copy of this project.

Last tested on: 2026-12-20 (tool versions and check commands, on one Windows 11 Home 64-bit laptop)

> [!WARNING]
> Never put passwords, tokens or keys in any file in this project. Anything you upload to GitHub can stay in its history, even after you delete it.

## Contents

- [Before you start](#before-you-start)
- [Terminal basics](#terminal-basics)
- [Check winget, the installer tool](#check-winget-the-installer-tool)
- [How each step works](#how-each-step-works)
- **Part A: Terminal and editor**
  - [Step 1: PowerShell 7](#step-1-powershell-7)
  - [Step 2: VS Code](#step-2-vs-code)
- **Part B: Coding tools**
  - [Step 3: .NET SDK 10](#step-3-net-sdk-10)
  - [Step 4: Node.js and npm](#step-4-nodejs-and-npm)
  - [Step 5: Git](#step-5-git)
  - [Step 6: Angular CLI](#step-6-angular-cli)
- **Part C: Docker**
  - [Step 7: WSL2 (restart needed)](#step-7-wsl2-restart-needed)
  - [Step 8: Docker Desktop](#step-8-docker-desktop)
- **Part D: Browser, certificate and command-line tools**
  - [Step 9: Microsoft Edge](#step-9-microsoft-edge)
  - [Step 10: HTTPS certificate](#step-10-https-certificate)
  - [Step 11: EF Core CLI](#step-11-ef-core-cli)
  - [Step 12: GitHub CLI](#step-12-github-cli)
  - [Step 13: Your Git identity](#step-13-your-git-identity)
  - [Step 14: Azure CLI](#step-14-azure-cli)
  - [Step 15: Azure Developer CLI](#step-15-azure-developer-cli)
  - [Step 16: VS Code extensions](#step-16-vs-code-extensions)
- **Part E: Get the project**
  - [Step 17: Sign in to GitHub](#step-17-sign-in-to-github)
  - [Step 18: Get access to the repo](#step-18-get-access-to-the-repo)
  - [Step 19: Clone the repo](#step-19-clone-the-repo)
  - [Step 20: Open and trust the folder](#step-20-open-and-trust-the-folder)
- [Final check](#final-check)
- [Using Git for the first time](#using-git-for-the-first-time)
- [Troubleshooting](#troubleshooting)
- [Glossary](#glossary)
- [What's next](#whats-next)

---

## Before you start

Work through this list first. It finds the problems that would otherwise stop you halfway.

### 1. Check your Windows version

1. Press the **Windows key + R**. A small "Run" box opens.
2. Type `winver` and press **Enter**.
3. Read the window that opens. It should say **Windows 11**, version **23H2** or newer.

| You have | What to do |
|----------|------------|
| Windows 11 Home or Pro | Continue. The author's laptop runs these tools on Home. <!-- TODO: verify - Docker's requirements page lists Pro, Enterprise and Education, but does not list Home --> |
| Windows 11, older than 23H2 | Run Windows Update first (check 9 below). |
| Windows 10 | Upgrade to Windows 11 if your computer allows it. Microsoft ended normal support for Windows 10 in October 2025. Many steps may still work, but menus differ and this guide wasn't tested on it. |
| macOS or Linux | This guide doesn't cover them. |

### 2. Check that your computer is 64-bit with an Intel or AMD processor

1. Open **Settings**, then **System**, then **About**.
2. Find **System type**. It should say **64-bit operating system, x64-based processor**.

> [!IMPORTANT]
> If it says **ARM-based processor**, stop here. The SQL Server container this project uses runs only on Intel and AMD processors.

On the same page, check whether **Edition** says **S mode**. S mode blocks apps from outside the Microsoft Store. To leave it, open **Settings**, **System**, **Activation**, and follow the link to switch out of S mode. Leaving is free, but you can't go back.

### 3. Check memory and disk space

| | Minimum | Recommended |
|---|---------|-------------|
| Memory (RAM) | 8 GB | 16 GB, because Docker and SQL Server use a lot |
| Free disk space | 25 GB <!-- TODO: verify - estimate, not measured --> | 40 GB or more |
| Disk type | Any | SSD. On an older hard disk (HDD), everything takes much longer |

- RAM is shown in **Settings**, **System**, **About**, next to **Installed RAM**.
- Free space is shown in **Settings**, **System**, **Storage**.

With 8 GB of RAM, close your browser and other apps while Docker is running.

### 4. Check that you have administrator rights

An administrator account is allowed to install software.

1. Open **Settings**, then **Accounts**.
2. Look under your name. It should say **Administrator**.

**On a college or company laptop,** you may not have these rights. Send this guide to the IT team and ask them to install the tools. Don't try to get around the restriction.

### 5. Check your internet connection

- The main installers add up to about 1.6 GB. With WSL, extensions and Docker images, plan for 4 to 6 GB. <!-- TODO: verify - only the 1.6 GB of installers was measured -->
- College and office Wi-Fi often blocks installs. If downloads fail there, use your home network.

### 6. Check that virtualization is on

Virtualization lets your computer run a second system inside Windows. WSL2 and Docker can't work without it.

1. Press **Ctrl + Shift + Esc** to open Task Manager.
2. Click **Performance**, then **CPU**.
3. Find **Virtualization**. It should say **Enabled**.

**If it says Disabled,** you need to turn it on in the BIOS/UEFI. That's the settings screen that runs before Windows starts.

> [!WARNING]
> Before you change BIOS settings, save your BitLocker recovery key from [aka.ms/myrecoverykey](https://aka.ms/myrecoverykey). BitLocker encrypts your disk, and Windows may ask for this key on the next start. In the BIOS, change only the virtualization setting.

1. Save your work and restart the computer.
2. As it starts, press the BIOS key again and again. Common keys: **F2** or **F12** (Dell), **F10** or **Esc** (HP), **F2** (Acer), **F2** or **Del** (ASUS), **F1** or **F2** (Lenovo).
3. Look for **Intel Virtualization Technology**, **Intel VT-x**, **AMD-V** or **SVM Mode**. It's often under **Advanced**, **CPU** or **Security**.
4. Set it to **Enabled**.
5. Save and exit (often **F10**).
6. Check Task Manager again.

If you can't find the setting, search your laptop maker's support site for your model name and "enable virtualization". Microsoft also has [general instructions](https://support.microsoft.com/windows/enable-virtualization-on-windows-c5578302-6e43-4b4b-a449-8ced115f58e1).

### 7. Create a GitHub account

GitHub is the website that stores this project.

1. Go to [github.com/signup](https://github.com/signup).
2. Sign up with a **personal** email address, so you keep the account after you leave a college or company.
3. Open the email from GitHub and confirm your address.

You don't need an Azure account now. Azure is Microsoft's cloud service, and it's used only in a later part of the project.

### 8. Read the Docker license note

Docker Desktop is free for personal use, education and small businesses. Companies with more than 250 employees or more than $10 million in yearly revenue need a paid plan. See [Docker's license terms](https://docs.docker.com/subscription/desktop-license/).

### 9. Update Windows

1. Open **Settings**, then **Windows Update**.
2. Click **Check for updates** and install everything offered.
3. Restart your computer, even if Windows doesn't ask you to.

---

## Terminal basics

A **terminal** is a window where you type commands instead of clicking buttons. **PowerShell** is the program inside it that runs them.

### Open a normal window

1. Press the **Windows key**.
2. Type `terminal`.
3. Click **Terminal** (or **Windows Terminal**).

You'll see a line like `PS C:\Users\YourName>`. This is the **prompt**. It means PowerShell is ready for a command.

### Open an administrator window

An administrator window is allowed to change Windows itself. Use one only when a step says so.

1. Press the **Windows key** and type `terminal`.
2. Right-click **Terminal** and choose **Run as administrator**.
3. Windows asks "Do you want to allow this app to make changes to your device?" This is called **UAC** (User Account Control). Click **Yes**.

The window's title or tab usually starts with **Administrator**. Close this window when the step is done.

### Run a command

1. Point at the gray command box in this guide and click the copy icon in its corner.
2. Click inside the terminal and press **Ctrl + V**.
3. Press **Enter**.

Good to know:

- **It's finished** when the prompt (`PS C:\...>`) comes back. Until then, wait. Some installs show nothing for several minutes.
- **An error** is usually red text. Read the first line. It normally says what went wrong.
- **To stop a command,** press **Ctrl + C**.
- **After installing a tool, open a new window.** A window that was already open can't find new tools. This is because of PATH, the list of folders Windows searches for commands. Each window reads that list once, when it opens.

> [!IMPORTANT]
> Run one command at a time. Read the output before you run the next one.

### Which PowerShell is open?

Windows comes with **Windows PowerShell 5.1**, which is old. This project uses **PowerShell 7**, which you install in Step 1. They are separate programs and can both be on your computer.

```powershell
$PSVersionTable.PSVersion
```

Look at the number under **Major**. `7` is PowerShell 7. `5` is the old one.

---

## Check winget, the installer tool

**winget** downloads and installs programs when you type a command. It comes with Windows 11.

1. Open a normal terminal window.
2. Run:

   ```powershell
   winget --version
   ```

3. You should see a version number, such as `v1.30.320`. Any version is fine here.

**If you see "not recognized":** open [App Installer in the Microsoft Store](https://apps.microsoft.com/detail/9nblggh4nns1), click **Get** or **Update**, and open a new terminal window. If it still fails, see [T01](#t01).

**The first time you use winget,** it asks "Do you agree to all the source agreements terms?" Type `Y` and press **Enter**.

---

## How each step works

Every install step has the same six parts:

1. **What it is** and why the project needs it
2. **Open:** which window to use
3. **Run:** the command
4. **You'll see:** what appears, and what to click or type
5. **Check it worked:** a command, and the result you should get
6. **If it didn't work:** where to find help

Four things apply to every `winget install` step:

- A UAC window may ask for permission. Click **Yes**. It sometimes hides behind other windows, so look for a flashing icon on the taskbar.
- At the end you should see **Successfully installed**.
- If you see **No available upgrade found**, you already have the tool. Run the check and move on.
- If the install itself fails, see [T02](#t02) for source errors, [T08](#t08) if it's blocked, [T09](#t09) for network errors, or [T14](#t14) if your disk is full.

---

## Part A: Terminal and editor

### Step 1: PowerShell 7

1. **What it is:** the modern version of the terminal program. You use it for every step in this guide.
2. **Open:** a normal terminal window. It will be PowerShell 5.1, which is fine for this step only.
3. **Run:**

   ```powershell
   winget install --id Microsoft.PowerShell -e
   ```

4. **You'll see:** a download bar, and possibly a UAC window. Click **Yes**.
5. **Check it worked:** first make PowerShell 7 your default, so it opens every time.
   1. Close every terminal window, then open a new one.
   2. Press **Ctrl + ,** (Ctrl and the comma key) to open the settings.
   3. Click **Startup**. Under **Default profile**, choose **PowerShell**. Don't choose **Windows PowerShell**, which is the old one.
   4. Click **Save**, close the window, and open a new one.
   5. Run this:

      ```powershell
      $PSVersionTable.PSVersion
      ```

      The number under **Major** should be `7`.
6. **If it didn't work:** see [T05](#t05), or use the [official download page](https://learn.microsoft.com/powershell/scripting/install/installing-powershell-on-windows).

> [!IMPORTANT]
> From here on, "a normal window" always means PowerShell 7. Windows PowerShell 5.1 blocks `npm` and `ng` with the error "running scripts is disabled on this system" ([T03](#t03)).

### Step 2: VS Code

1. **What it is:** Visual Studio Code, the editor where you write, run and debug the project's code.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id Microsoft.VisualStudioCode -e
   ```

4. **You'll see:** a download bar, then "Successfully installed".
5. **Check it worked:** open a **new** window and run:

   ```powershell
   code --version
   ```

   You should see three lines. The first is a version number, such as `1.151.1`.
6. **If it didn't work:** if `code` is not recognized in a new window, see [T06](#t06), or use the [official download page](https://code.visualstudio.com/download). In the installer, keep **Add to PATH** ticked.

> [!IMPORTANT]
> **Checkpoint A.** Open a new window and run these two checks, one at a time. Continue only when the first shows `7` under Major and the second shows a version number.

```powershell
$PSVersionTable.PSVersion
```

```powershell
code --version
```

---

## Part B: Coding tools

### Step 3: .NET SDK 10

1. **What it is:** Microsoft's toolkit for building and running C# programs. SDK means Software Development Kit. The project's API, the part that handles data behind the website, runs on it.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id Microsoft.DotNet.SDK.10 -e
   ```

4. **You'll see:** a download bar and a UAC window. Click **Yes**.
5. **Check it worked:** open a **new** window and run:

   ```powershell
   dotnet --list-sdks
   ```

   One line should start with `10.0.`, such as `10.0.405 [C:\Program Files\dotnet\sdk]`.
6. **If it didn't work:** see [T04](#t04), or use the [official download page](https://dotnet.microsoft.com/download/dotnet/10.0). Choose **SDK**, not Runtime, and **x64**.

### Step 4: Node.js and npm

1. **What it is:** Node.js runs JavaScript outside a browser, and npm (its package manager) downloads JavaScript tools. Angular needs both. You install the LTS version, which means Long-Term Support: the stable one.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id OpenJS.NodeJS.LTS -e
   ```

4. **You'll see:** a download bar and a UAC window. Click **Yes**.
5. **Check it worked:** open a **new** window and run these one at a time:

   ```powershell
   node -v
   ```

   ```powershell
   npm -v
   ```

   You should see `v24.15.0` or newer for Node.js, and `11` or newer for npm. Odd-numbered Node.js versions, such as 25, don't work with Angular 22.
6. **If it didn't work:** for "running scripts is disabled", see [T03](#t03). For "not recognized", see [T04](#t04). You can also use the [official download page](https://nodejs.org/en/download).

### Step 5: Git

1. **What it is:** a tool that records every change to the code, so you can undo mistakes and share work.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id Git.Git -e
   ```

4. **You'll see:** a download bar and a UAC window. Click **Yes**.
5. **Check it worked:** open a **new** window and run:

   ```powershell
   git --version
   ```

   You should see something like `git version 2.56.1.windows.2`. Version 2.40 or newer is fine.
6. **If it didn't work:** see [T04](#t04), or use the [official download page](https://git-scm.com/downloads/win) and keep every default option.

### Step 6: Angular CLI

1. **What it is:** the `ng` command, which creates and runs Angular websites. CLI means Command-Line Interface: a program you use by typing. The project's website is built with Angular.
2. **Open:** a normal window, opened after Step 4.
3. **Run:**

   ```powershell
   npm install -g @angular/cli
   ```

4. **You'll see:** a line like "added 300 packages". Yellow `npm warn` lines are normal. Later, `ng` may ask to share usage data with the Angular team. Type `N` or `Y`, then press **Enter**. Either answer works.
5. **Check it worked:**

   ```powershell
   ng version
   ```

   You should see a large "Angular CLI" logo, then a line such as `Angular CLI : 22.3.2`. Version 22 or newer is fine.
6. **If it didn't work:** see [T03](#t03), [T04](#t04) or, for network errors, [T09](#t09). Official page: [angular.dev/installation](https://angular.dev/installation).

> [!IMPORTANT]
> **Checkpoint B.** Open a new window and run these four checks, one at a time. Continue only when all four show a version number.

```powershell
dotnet --list-sdks
```

```powershell
node -v
```

```powershell
git --version
```

```powershell
ng version
```

---

## Part C: Docker

### Step 7: WSL2 (restart needed)

1. **What it is:** Windows Subsystem for Linux, version 2. It runs Linux, another operating system, inside Windows. Docker Desktop needs it.
2. **Open:** PowerShell 7 **as administrator** ([how](#open-an-administrator-window)).
3. **Run:**

   ```powershell
   wsl --install
   ```

4. **You'll see:** several downloads, including **Ubuntu**, a version of Linux. Then a message may say that the changes need a restart.
5. **Check it worked:** save your work and restart first.
   1. Close the administrator window.
   2. Open the **Start** menu, click **Power**, then **Restart**.
   3. After the restart, an Ubuntu window may open by itself and ask for a username and password. Choose a short lowercase name and a new password, and store the password somewhere safe. Nothing appears while you type the password. That's normal.
   4. Open a normal window and run:

      ```powershell
      wsl --status
      ```

      You should see `Default Version: 2`. The other lines may differ.
6. **If it didn't work:** for a virtualization error, see [T11](#t11). If the install is stuck or WSL asks for an update, see [T12](#t12). Official page: [Install WSL](https://learn.microsoft.com/windows/wsl/install).

> [!WARNING]
> Don't skip the restart. Docker Desktop may not start without it.

### Step 8: Docker Desktop

1. **What it is:** a program that runs **containers**. A container is a ready-made package holding a program and everything it needs. This project runs its SQL Server database in one. Docker Compose, which starts several containers together, is included.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id Docker.DockerDesktop -e
   ```

4. **You'll see:** a download of about 600 MB, then a UAC window. Click **Yes**. If Windows asks you to sign out or restart, do it. Next, start Docker for the first time:
   1. Press the **Windows key**, type `Docker Desktop`, and open it.
   2. Read the service agreement and click **Accept** to continue.
   3. If it offers **Use recommended settings**, keep that option and click **Finish**.
   4. If it asks you to sign in or answer a survey, you can click **Skip**. You don't need a Docker account.
   5. Wait for the engine, the part that runs containers, to start. The first start can take a few minutes. When it's ready, the bottom-left corner of the window shows **Engine running** in green. <!-- TODO: verify - first-run screens and this label in Docker Desktop 4.103 or newer -->
   6. Open **Settings** and then **General**.
   7. Tick **Start Docker Desktop when you sign in to your computer**.
   8. Confirm that **Use the WSL 2 based engine** is ticked. If you can't change it or don't see it, leave it. <!-- TODO: verify - how this option appears on Windows Home -->
   9. Click **Apply** (or **Apply & restart**) if the button is active.
5. **Check it worked:** open a **new** window and run these one at a time:

   ```powershell
   docker version
   ```

   You should see two sections: **Client** and **Server**. If **Server** is missing, the engine isn't running yet.

   ```powershell
   docker compose version
   ```

   You should see something like `Docker Compose version v5.8.1`.
6. **If it didn't work:** for "failed to connect to the docker API" or "Engine stopped", see [T13](#t13). Official page: [Install Docker Desktop on Windows](https://docs.docker.com/desktop/setup/install/windows-install/).

> [!IMPORTANT]
> **Checkpoint C.** Run these three checks, one at a time. Continue only when the first shows `Default Version: 2`, the second shows a **Server** section, and the third shows a version number.

```powershell
wsl --status
```

```powershell
docker version
```

```powershell
docker compose version
```

---

## Part D: Browser, certificate and command-line tools

### Step 9: Microsoft Edge

1. **What it is:** a web browser that comes with Windows 11. VS Code uses it to debug the Angular website, so there's nothing to install.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   Test-Path "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
   ```

4. **You'll see:** one word, `True` or `False`.
5. **Check it worked:** the word is `True`.
6. **If it didn't work:** for `False`, install Edge from the [official download page](https://www.microsoft.com/edge/download). Don't check with `Get-Command msedge`. It prints nothing even when Edge is installed ([T15](#t15)).

### Step 10: HTTPS certificate

1. **What it is:** a small file that lets your browser open the API at `https://localhost` without a security warning. HTTPS is the secure version of a web address, and `localhost` means "this computer".
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   dotnet dev-certs https --trust
   ```

4. **You'll see:** a Windows box titled **Security Warning**, asking whether to install a certificate for `localhost`. Click **Yes**. It's safe here because your own computer created the certificate.
5. **Check it worked:**

   ```powershell
   dotnet dev-certs https --check --trust
   ```

   You should see a line starting with `A trusted certificate was found`.
6. **If it didn't work:** if you clicked **No** or closed the box, see [T16](#t16). Official page: [dotnet dev-certs](https://learn.microsoft.com/dotnet/core/tools/dotnet-dev-certs).

### Step 11: EF Core CLI

1. **What it is:** the `dotnet ef` command. EF Core (Entity Framework Core) connects C# code to a database. This tool updates the database's tables when the code changes, which is called a migration.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   dotnet tool install --global dotnet-ef
   ```

4. **You'll see:** a message that `dotnet-ef` was successfully installed.
5. **Check it worked:** open a **new** window and run:

   ```powershell
   dotnet ef --version
   ```

   You should see `Entity Framework Core .NET Command-line Tools` and a version, `10.0` or newer. Version 11 works with .NET SDK 10.
6. **If it didn't work:** see [T17](#t17), which also shows how to switch to version 10. Official page: [EF Core tools](https://learn.microsoft.com/ef/core/cli/dotnet).

### Step 12: GitHub CLI

1. **What it is:** the `gh` command. It signs you in to GitHub from the terminal, so Git can download and upload code.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id GitHub.cli -e
   ```

4. **You'll see:** a download bar and a UAC window. Click **Yes**.
5. **Check it worked:** open a **new** window and run:

   ```powershell
   gh --version
   ```

   You should see something like `gh version 2.108.0`.
6. **If it didn't work:** see [T04](#t04), or use the [official download page](https://cli.github.com/).

### Step 13: Your Git identity

1. **What it is:** the name and email that Git stores with every change you save. Use your own. The email should be one that's on your GitHub account.
2. **Open:** a normal window, opened after Step 5.
3. **Run:** these three commands, one at a time.

   **Replace `Your Name` with your own name. Keep the quotes.**

   ```powershell
   git config --global user.name "Your Name"
   ```

   **Replace `you@example.com` with the email on your GitHub account. Keep the quotes.**

   ```powershell
   git config --global user.email "you@example.com"
   ```

   Run this one as it is. It names the main line of work `main` in projects you create.

   ```powershell
   git config --global init.defaultBranch main
   ```

4. **You'll see:** nothing. No output means it worked.
5. **Check it worked:**

   ```powershell
   git config --global --list
   ```

   Look for `user.name`, `user.email` and `init.defaultbranch=main`. If the list fills the screen, press **Q** to leave it.
6. **If it didn't work:** see [T18](#t18). To fix a typo, run the same command again.

> [!TIP]
> Anyone who can see the project can see this email. To hide yours, open [github.com/settings/emails](https://github.com/settings/emails), turn on **Keep my email addresses private**, and use the address ending in `@users.noreply.github.com` shown there.

### Step 14: Azure CLI

1. **What it is:** the `az` command, which manages Azure, Microsoft's cloud service. A later part of the project uses it. You only install it now.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id Microsoft.AzureCLI -e
   ```

4. **You'll see:** a download bar and a UAC window. Click **Yes**. The install can take several minutes.
5. **Check it worked:** open a **new** window and run:

   ```powershell
   az version
   ```

   You should see a short list that includes `"azure-cli"` and a version number.
6. **If it didn't work:** see [T04](#t04), or use the [official download page](https://learn.microsoft.com/cli/azure/install-azure-cli-windows).

> [!TIP]
> You don't need to sign in to Azure now. If you run `az login` and see "No subscriptions found", that's fine for working on your own computer ([T23](#t23)).

### Step 15: Azure Developer CLI

1. **What it is:** the `azd` command, which uploads a whole application to Azure. It's also for a later part of the project.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   winget install --id Microsoft.Azd -e
   ```

4. **You'll see:** a download bar, and possibly a UAC window. Click **Yes**.
5. **Check it worked:** open a **new** window and run:

   ```powershell
   azd version
   ```

   You should see something like `azd version 1.41.0`.
6. **If it didn't work:** see [T04](#t04), or use the [official download page](https://learn.microsoft.com/azure/developer/azure-developer-cli/install-azd).

### Step 16: VS Code extensions

1. **What it is:** extensions are add-ons that teach VS Code about C#, Angular, Docker and SQL Server.
2. **Open:** a normal window.
3. **Run:** copy this whole block and paste it once. Here it's fine to run several commands together. If the terminal warns about pasting several lines, choose **Paste anyway**. Press **Enter** at the end.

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

4. **You'll see:** "was successfully installed" or "is already installed" for each one. A `url.parse()` DeprecationWarning is harmless ([T07](#t07)).
5. **Check it worked:**

   ```powershell
   code --list-extensions
   ```

   All 11 names should be in the list. Capital letters may differ. Extra names are normal, because some extensions install helpers.
6. **If it didn't work:** see [T06](#t06) if `code` is not recognized, or [T09](#t09) for network errors. Run the line again for any extension that's missing.

<details>
<summary>What each extension does</summary>

| Extension | What it's for |
|-----------|---------------|
| C# Dev Kit (`ms-dotnettools.csdevkit`) | Shows C# projects and runs tests |
| C# (`ms-dotnettools.csharp`) | Code suggestions and debugging for C# |
| Angular Language Service (`Angular.ng-template`) | Code suggestions in Angular pages |
| Docker (`ms-azuretools.vscode-docker`) | Shows your containers and images |
| REST Client (`humao.rest-client`) | Sends test requests to the API from `.http` files |
| Prettier (`esbenp.prettier-vscode`) | Formats code neatly |
| ESLint (`dbaeumer.vscode-eslint`) | Points out code problems, once the Angular project has ESLint set up |
| EditorConfig (`EditorConfig.EditorConfig`) | Applies this project's file format rules |
| Azure Developer CLI (`ms-azuretools.azure-dev`) | Adds `azd` to VS Code |
| Azure Resources (`ms-azuretools.vscode-azureresourcegroups`) | Azure sign-in and browsing |
| SQL Server (`ms-mssql.mssql`) | Connects to the database and runs `.sql` files |

GitLens (`eamodio.gitlens`) is optional. It shows who changed each line of code.

</details>

> [!IMPORTANT]
> **Checkpoint D.** Open a new window and run these five checks, one at a time. Continue only when the first says a trusted certificate was found and the others show a version number.

```powershell
dotnet dev-certs https --check --trust
```

```powershell
dotnet ef --version
```

```powershell
gh --version
```

```powershell
az version
```

```powershell
azd version
```

---

## Part E: Get the project

### Step 17: Sign in to GitHub

1. **What it is:** this connects Git on your computer to your GitHub account. You do it once.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   gh auth login
   ```

4. **You'll see:** a few questions. Use the **arrow keys** to choose an answer, then press **Enter**. The wording may differ slightly between versions.

   | Question | Your answer |
   |----------|-------------|
   | Where do you use GitHub? | **GitHub.com** |
   | What is your preferred protocol for Git operations on this host? | **HTTPS** |
   | Authenticate Git with your GitHub credentials? | Type `Y` |
   | How would you like to authenticate GitHub CLI? | **Login with a web browser** |

   Then:
   1. The terminal shows a one-time code, such as `AB12-CD34`. Copy it.
   2. Press **Enter**. Your browser opens.
   3. Sign in to GitHub if it asks.
   4. Paste the code and click **Continue**.
   5. Click **Authorize**.
   6. Go back to the terminal. It should say **Logged in as** and your username.
   7. Run this command, which tells Git to use the same sign-in. It prints nothing when it works.

      ```powershell
      gh auth setup-git
      ```

5. **Check it worked:**

   ```powershell
   gh auth status
   ```

   You should see `Logged in to github.com account` and your username.
6. **If it didn't work:** run `gh auth login` again. A code works only for a short time, so use the new one.

> [!WARNING]
> Never share the one-time code, and never enter a code that someone else sends you. It gives access to your GitHub account.

### Step 18: Get access to the repo

A **repo** (repository) is a project folder whose history is tracked by Git. This one is **public**, so anyone can download it without asking.

1. Check that you can open [github.com/sagar-pandit/dev-practice](https://github.com/sagar-pandit/dev-practice) in your browser.
2. If you only want to download and use the project, go to Step 19.

**To upload changes to this repo,** the owner must add you as a collaborator:

1. Send the owner, [@sagar-pandit](https://github.com/sagar-pandit), your GitHub **username**. The owner adds you in the repo under **Settings**, then **Collaborators**.
2. Open the invitation email from GitHub. Check your spam folder too.
3. Click **View invitation**, then **Accept invitation**. Invitations expire after 7 days, so ask for a new one if yours has.

### Step 19: Clone the repo

1. **What it is:** cloning makes a full copy of the project on your computer.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   git clone https://github.com/sagar-pandit/dev-practice.git C:\dev\repo\dev-practice
   ```

   This creates the folder `C:\dev\repo\dev-practice` for you. Keep this location: it's short, has no spaces, and the other guides use it. Avoid the Desktop, Documents and OneDrive folders. OneDrive tries to sync thousands of small files, which slows everything down and can lock files.
4. **You'll see:** "Cloning into 'C:\dev\repo\dev-practice'..." and then some progress lines.
5. **Check it worked:**

   ```powershell
   Get-ChildItem C:\dev\repo\dev-practice
   ```

   The list should include `SETUP.md` and `SQL-SETUP.md`.
6. **If it didn't work:** for "Repository not found", see [T19](#t19). For "already exists and is not an empty directory", see [T20](#t20).

### Step 20: Open and trust the folder

1. **What it is:** VS Code asks whether you trust a folder before it runs code from it.
2. **Open:** a normal window.
3. **Run:**

   ```powershell
   code C:\dev\repo\dev-practice
   ```

4. **You'll see:** VS Code opens and asks "Do you trust the authors of the files in this folder?" Click **Yes, I trust the authors**.
5. **Check it worked:** the files are listed on the left, and there's no **Restricted Mode** message at the top or in the bottom bar.
6. **If it didn't work:** see [T21](#t21). In Restricted Mode, debugging and tasks are blocked.

---

## Final check

### Option 1: run the script

The project includes a script that runs every check for you. It installs nothing and changes nothing.

1. Make sure Docker Desktop is running.
2. Open a **new** normal window.
3. Go to the project folder:

   ```powershell
   cd C:\dev\repo\dev-practice
   ```

4. Run the script:

   ```powershell
   .\scripts\verify-setup.ps1
   ```

5. Read the results. Green **PASS** lines are good. Each red **FAIL** line has a hint below it.

You're done when the last line says that all checks passed. If something fails, fix the first **FAIL**, open a new window, and run the script again.

### Option 2: run the checks yourself

Open a new PowerShell 7 window, paste this block and press **Enter**. It only reads information, so it's safe to run all at once.

```powershell
$PSVersionTable.PSVersion
code --version
dotnet --list-sdks
node -v
npm -v
git --version
ng version
wsl --version
wsl --status
docker version
docker info --format "{{.OSType}} {{.ServerVersion}} {{.MemTotal}}"
docker compose version
Test-Path "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
dotnet dev-certs https --check --trust
dotnet ef --version
gh --version
gh auth status
git --no-pager config --global --list
az version
azd version
code --list-extensions
```

### What good output looks like

Your numbers can be higher than these.

<!-- TODO: verify - some minimum versions are cautious choices, not official limits. Official: Node.js for Angular 22, and WSL 2.1.5 for Docker Desktop. -->

| Tool | Minimum version | Tested with | Good output |
|------|-----------------|-------------|-------------|
| PowerShell 7 | 7.0 or newer | 7.7.1 | **Major** is `7` |
| VS Code | 1.100 or newer | 1.151.1 | A version number on the first line |
| .NET SDK | 10.0.x | 10.0.405 | A line starting with `10.0.` |
| Node.js | 24.15 or newer, even numbers only | 26.15.1 | `v26.x.x` |
| npm | 11 or newer | 11.21.3 | `11.x.x` |
| Git | 2.40 or newer | 2.56.1 | `git version 2.x` |
| Angular CLI | 22 or newer | 22.3.2 | `Angular CLI : 22.x.x` |
| WSL | 2.1.5 or newer | 3.0.5 | `Default Version: 2` in `wsl --status` |
| Docker Engine | 28 or newer | 29.10.2 | `docker version` shows a **Server** section |
| Docker memory | 2 GB (`2147483648`) | 8.3 GB | `linux`, a version, then a number at least this large. Docker normally gets about half of your RAM |
| Docker Compose | 2 or newer | 5.8.1 | `Docker Compose version v5.x` |
| Microsoft Edge | Any | Preinstalled | `True` |
| HTTPS certificate | Trusted | Trusted | `A trusted certificate was found` |
| EF Core CLI | 10.0 or newer | 11.0.1 | A version number |
| GitHub CLI | 2.40 or newer | 2.108.0 | A version number, and `Logged in to github.com` |
| Git identity | Set | Set | Your name, your email and `init.defaultbranch=main` |
| Azure CLI | 2.60 or newer | 2.94.1 | `"azure-cli": "2.x"` |
| Azure Developer CLI | 1.10 or newer | 1.41.0 | `azd version 1.x` |
| VS Code extensions | All 11 | All 11 | Every name from Step 16 |

---

## Using Git for the first time

**Git** records changes on your computer. **GitHub** stores a copy online. Saving your work takes three moves: choose the files (**add**), save a snapshot (**commit**), and upload it (**push**).

### Everyday commands

Go to the project folder first:

```powershell
cd C:\dev\repo\dev-practice
```

Download other people's latest changes before you start working:

```powershell
git pull
```

See which files you changed:

```powershell
git status
```

Choose a file to save. **Replace `SETUP.md` with the name of the file you changed.**

```powershell
git add SETUP.md
```

Save a snapshot. **Replace the text in quotes with a short description of your change.**

```powershell
git commit -m "docs: update setup guide"
```

Upload it to GitHub. This works only if you're a collaborator ([Step 18](#step-18-get-access-to-the-repo)).

```powershell
git push
```

### Keep secrets out of Git

> [!WARNING]
> Never commit passwords, tokens, keys, or connection strings that contain a password. If you push one by mistake, change that password right away. Deleting the file isn't enough, because Git keeps the old version.

- Run `git status` before every commit. It must not list `.env` or any file with a password in it.
- Once the project has a .NET API, keep its passwords in **User Secrets**. This stores them in your Windows user folder, outside the project. The command is `dotnet user-secrets`, and [Microsoft's guide](https://learn.microsoft.com/aspnet/core/security/app-secrets) shows how to use it.

### Three settings files in this project

These came with the clone, so you don't need to create them. Their names start with a dot.

**`.gitignore`** lists files that Git should leave out: secrets, and files that tools create again when needed.

```text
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

Don't add `.vscode/` to this list. The project will share its debug settings from that folder.

**`.gitattributes`** makes Git use the same line endings on every computer. A line ending is the invisible mark at the end of each line. Windows normally uses one called CRLF, and Linux uses LF. This project uses LF everywhere.

```text
# Use LF line endings for all text files, in Git and on disk
* text=auto eol=lf
```

**`.editorconfig`** makes VS Code save files with LF too. It needs the EditorConfig extension from Step 16.

```text
root = true

# Match .gitattributes: save files with LF line endings
[*]
end_of_line = lf
```

If Git warns that "LF will be replaced by CRLF" or "CRLF will be replaced by LF", ignore it. It's harmless. To check the files, run:

```powershell
git ls-files --eol
```

Every text file should show `i/lf` and `w/lf`.

---

## Troubleshooting

Find the message you see, then run the fix. Try these two first, because they solve most problems:

1. Open a **new** PowerShell 7 window and try again.
2. Restart the computer and try again.

### Terminal and install problems

| ID | What you see | Why | Fix |
|----|--------------|-----|-----|
| <a id="t01"></a>T01 | `winget : The term 'winget' is not recognized` | App Installer is missing, or Windows hasn't finished setting it up | Install or update [App Installer](https://apps.microsoft.com/detail/9nblggh4nns1). If it's already installed, run `Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe` in **Windows PowerShell**. Then open a new window. |
| <a id="t02"></a>T02 | `Failed when opening source(s)` | winget's list of programs is damaged or couldn't be downloaded | In an administrator window, run `winget source reset --force`. Then run the install again. |
| <a id="t03"></a>T03 | `npm : ... running scripts is disabled on this system` (or the same for `ng`) | You're in Windows PowerShell 5.1, which blocks scripts | Use PowerShell 7. To allow scripts in 5.1 as well, run `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned` in a 5.1 window. |
| <a id="t04"></a>T04 | `dotnet`, `node`, `git`, `ng` or another tool `is not recognized` right after you installed it | The open window still has the old PATH | Close the window and open a new one. If that fails, restart the computer. If it still fails, reinstall the tool ([T10](#t10)). |
| <a id="t05"></a>T05 | `$PSVersionTable.PSVersion` shows **Major** `5` | Windows opened the old PowerShell | Type `pwsh` and press **Enter** to switch now. To change the default, repeat part 5 of [Step 1](#step-1-powershell-7). Ignore Start menu entries with "ISE" or "x86" in the name. |
| <a id="t06"></a>T06 | `code : The term 'code' is not recognized` | VS Code isn't on PATH | Open a new window. If it still fails, run the [VS Code installer](https://code.visualstudio.com/download) again and tick **Add to PATH**. |
| <a id="t07"></a>T07 | `DeprecationWarning: url.parse()` while installing extensions | VS Code's installer uses an older Node.js feature | Harmless. Ignore it. |
| <a id="t08"></a>T08 | `This app has been blocked by your system administrator`, or your antivirus removes an installer | A company policy or antivirus program blocked it | On a managed laptop, ask IT. On your own laptop, download from the official page linked in the step and try again. Don't turn off your antivirus. |
| <a id="t09"></a>T09 | npm: `ETIMEDOUT`, `ECONNRESET` or `SELF_SIGNED_CERT_IN_CHAIN`. winget: `InternetOpenUrl() failed` or `0x80072efd` | A proxy or firewall on your network blocks the download | Try your home network. On a company network, ask IT for the proxy address. Then run `npm config set proxy http://proxy.example.com:8080` and `npm config set https-proxy http://proxy.example.com:8080`. **Replace `http://proxy.example.com:8080` with the address from IT.** To undo it, run `npm config delete proxy` and `npm config delete https-proxy`. If winget is blocked, use the official download page linked in the step. |
| <a id="t10"></a>T10 | A tool is broken and you want to start again | The install was interrupted or damaged | See [Uninstall and retry a tool](#uninstall-and-retry-a-tool). |

### WSL, Docker and disk problems

| ID | What you see | Why | Fix |
|----|--------------|-----|-----|
| <a id="t11"></a>T11 | `0x80370102`, or Docker says `Virtualization support not detected` | Virtualization is off, or a Windows feature is off | Follow [check 6](#6-check-that-virtualization-is-on). If it already says **Enabled**, run `dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart` in an administrator window, then restart. |
| <a id="t12"></a>T12 | `wsl --install` stays at 0%, or a message says WSL needs updating | The download is stuck, or WSL is old | Press **Ctrl + C**. In an administrator window, run `wsl --update`, then restart. If the install still sticks, run `wsl --install --web-download`. |
| <a id="t13"></a>T13 | `failed to connect to the docker API`, or Docker Desktop shows `Engine stopped` | Docker Desktop isn't open, or its engine didn't start | Open Docker Desktop and wait a few minutes. If it doesn't start, quit it and run `wsl --shutdown`, then `wsl --update`. Open it again. If that fails, restart the computer and see [Docker's help page](https://docs.docker.com/desktop/troubleshoot-and-support/troubleshoot/). |
| <a id="t14"></a>T14 | `no space left on device`, or `There is not enough space on the disk` | Your disk is full | Run `Get-PSDrive C` to see the free space. Clean up in **Settings**, **System**, **Storage**. To delete Docker images you don't use, run `docker image prune -a`. They download again when needed. |

### .NET and browser problems

| ID | What you see | Why | Fix |
|----|--------------|-----|-----|
| <a id="t15"></a>T15 | `Get-Command msedge` prints nothing | Edge is installed but isn't on PATH | Use the `Test-Path` command from [Step 9](#step-9-microsoft-edge). |
| <a id="t16"></a>T16 | `There was an error trusting the HTTPS developer certificate` | The security box was closed, or you clicked **No** | Run `dotnet dev-certs https --clean`, then `dotnet dev-certs https --trust`. Click **Yes** in both boxes. |
| <a id="t17"></a>T17 | `dotnet-ef does not exist`, errors from `dotnet ef`, or `No NuGet sources are defined or enabled` | The window is old, the version doesn't suit the project, or .NET has no download address | Open a new window first. To switch to version 10, run `dotnet tool update --global dotnet-ef --version "10.*" --allow-downgrade`. For the NuGet message, run `dotnet nuget add source https://api.nuget.org/v3/index.json -n nuget.org` and install again. |

### Git, VS Code and Azure problems

| ID | What you see | Why | Fix |
|----|--------------|-----|-----|
| <a id="t18"></a>T18 | `git config --global user.name` prints nothing, or Git says `Please tell me who you are` | Your Git identity isn't set | Follow [Step 13](#step-13-your-git-identity). |
| <a id="t19"></a>T19 | `remote: Repository not found` when you clone, or `Permission to sagar-pandit/dev-practice.git denied` when you push | When you clone: the address has a typo, or the repo has been made private. When you push: you aren't a collaborator, or you're signed in to a different account | Copy the clone command from [Step 19](#step-19-clone-the-repo) again. To push, run `gh auth status` to check the username, then follow [Step 18](#step-18-get-access-to-the-repo). |
| <a id="t20"></a>T20 | `destination path 'C:\dev\repo\dev-practice' already exists and is not an empty directory` | The folder already has files in it | Run `Get-ChildItem C:\dev\repo\dev-practice`. If the project is there, you've already cloned it. If not, rename the old folder with `Rename-Item C:\dev\repo\dev-practice dev-practice-old` and clone again. |
| <a id="t21"></a>T21 | VS Code shows `Restricted Mode`, and debugging or tasks are blocked | The folder isn't trusted | Click **Manage** next to the message, then **Trust**. If you don't see the message, press **Ctrl + Shift + P** and run **Workspaces: Manage Workspace Trust**. |
| <a id="t22"></a>T22 | `LF will be replaced by CRLF`, or the reverse | Git is adjusting invisible line endings | Harmless. Ignore it. Run `git ls-files --eol` to check. |
| <a id="t23"></a>T23 | `No subscriptions found` after `az login` | Your account has no Azure subscription | Fine for working on your own computer. You need one only for the later Azure part. Read its costs before you create it. |
| <a id="t24"></a>T24 | `crud.sql` lost its database connection after you moved it | VS Code ties the connection to the file's location | Click **Connect to MSSQL** in the bottom bar and choose the connection again. |

### Uninstall and retry a tool

**For a tool you installed with winget,** remove it, restart, and repeat its step. This example removes Node.js. **Replace `OpenJS.NodeJS.LTS` with the ID from the tool's step.**

```powershell
winget uninstall --id OpenJS.NodeJS.LTS -e
```

**For the Angular CLI:**

```powershell
npm uninstall -g @angular/cli
```

**For the EF Core CLI:**

```powershell
dotnet tool uninstall --global dotnet-ef
```

> [!WARNING]
> Uninstalling Docker Desktop can delete all your containers and the databases inside them. Back up your data first. [SQL-SETUP.md](SQL-SETUP.md) has the commands, but they haven't been tested yet, so check that your backup file exists before you uninstall.

---

## Glossary

| Word | Meaning |
|------|---------|
| Terminal | A window where you type commands |
| PowerShell 7 and 5.1 | Two versions of the program that runs your commands. 7 is the modern one. 5.1 is the old one built into Windows |
| Admin window | A terminal that's allowed to change Windows itself |
| PATH | The list of folders Windows searches when you type a command |
| SDK | Software Development Kit: the tools for building programs in one technology |
| CLI | Command-Line Interface: a program you use by typing |
| npm | The tool that downloads JavaScript packages |
| WSL2 | Windows Subsystem for Linux, version 2: runs Linux inside Windows |
| Container | A running package that holds a program and everything it needs |
| Docker image | The template a container is created from |
| Git and GitHub | Git tracks changes on your computer. GitHub is a website that stores Git projects |
| Repo | Repository: a project folder tracked by Git |
| Clone | To copy a repo from GitHub to your computer |
| Commit | A saved snapshot of your changes |
| Push | To upload your commits to GitHub |
| Extension | An add-on for VS Code |
| LTS | Long-Term Support: a stable version that gets fixes for a long time |

---

## What's next

Your computer can now build .NET APIs, run Angular websites and run containers.

Next, follow [SQL-SETUP.md](SQL-SETUP.md). It shows you how to start SQL Server in a Docker container, connect to it from VS Code, and create the sample database with `db/crud.sql`. The database isn't stored in Git, so everyone creates their own.

For the record of how the author's own laptop was set up, see [docs/SETUP-LOG.md](docs/SETUP-LOG.md).
