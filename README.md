# 📦 Gitea Scripts

## ⚙️ Konfiguration

Alle Skripte verwenden eine `.env` Datei im selben Ordner.

Eine Vorlage findest du in `.env.example`.

```bash
cp .env.example .env
```

### Inhalt der `.env`

```env
BASE_URL=https://gitea.example.com/api/v1
GIT_BASE=https://gitea.example.com
ADMIN=admin
TOKEN=your_api_token
```

- **BASE_URL** → Gitea API Endpoint  
- **GIT_BASE** → Basis-URL für Git (Clone/Push)  
- **ADMIN** → Benutzer mit Admin-Rechten  
- **TOKEN** → API Token (mit ausreichenden Rechten)

---

## 📁 Skripte

- **createUsers.sh** → erstellt User (`lehrling1..20`)
- **deleteUsers.sh** → löscht diese User  
- **createRepos.sh** → erstellt PRG & DB Repos  
- **deleteRepos.sh** → löscht alle Repos  
- **pushPrgTemplate.sh** → pusht PRG Template in alle Repos  
- **pushDbTemplate.sh** → pusht DB Template in alle Repos  
- **archivePrgRepos.sh** → archiviert PRG Repos  
- **archiveDbRepos.sh** → archiviert DB Repos  
- **removePrgCollab.sh** → entfernt Collaborators (PRG)  
- **removeDbCollab.sh** → entfernt Collaborators (DB)  

---


