# CloudSyncGuardian

CloudSyncGuardian is a lightweight **real-time directory monitoring and synchronization tool** built in **Bash**.  
It watches critical directories for changes and immediately syncs updates to a backup location (local or remote).  

This tool is ideal for **Linux administrators, cloud engineers, and DevOps teams** who want a simple, script-based way to protect important files without relying on heavy third-party software.

---

## 🚀 Features
- Real-time monitoring of directories using `inotifywait`.
- Automatic sync of files to a backup location using `rsync`.
- Logs all detected changes with timestamps.
- Supports **local backups** by default, with an option to extend for **remote/cloud sync**.
- Lightweight and easy to set up — only Bash + inotify-tools + rsync.

---

## 📂 Project Structure

