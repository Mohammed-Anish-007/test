# Techfos Jira — live karne ki guide (Deploy guide)

Ye app teen tarah chal sakta hai. Code ek hi hai, sirf data kahan rakha jata hai wo badalta hai:

| Mode | Kab | Data kahan |
|---|---|---|
| **Website (Firebase)** | `public/config.js` mein Firebase config bhara ho | Google Cloud Firestore — poori team ka ek hi database, live sync |
| **Desktop file** | `index.html` seedha kholo | Sirf usi computer ke browser mein |
| **claude.ai link** | Claude artifact | Claude ka shared database |

Live website ke liye **Firebase** use hota hai: login (Authentication) + database (Firestore) + hosting. Chhoti team ke liye free plan kaafi hai.

---

## 1. Firebase project banao (10 minute, ek baar)

1. https://console.firebase.google.com par **Add project** → naam `techfos-jira` → Google Analytics band kar sakte ho → **Create**.
2. **Build → Authentication → Get started → Sign-in method**:
   - **Email/Password** → Enable → Save
   - **Google** → Enable → support email chuno → Save
3. **Build → Firestore Database → Create database** → location **asia-south1 (Mumbai)** → **Start in production mode** → Create.
4. **Project settings (⚙️) → General → Your apps → Web (`</>`)** → nickname `techfos-jira-web` → Register.
   Jo `firebaseConfig` dikhe, uski values `public/config.js` mein bharo:
   ```js
   window.TECHFOS_FIREBASE_CONFIG = {
     apiKey: "AIza...",
     authDomain: "techfos-jira.firebaseapp.com",
     projectId: "techfos-jira",
     storageBucket: "techfos-jira.appspot.com",
     messagingSenderId: "1234567890",
     appId: "1:1234567890:web:abc123"
   };
   ```
   Ye values password nahi hain — har website mein public hoti hain. Suraksha `firestore.rules` se hoti hai.

## 2. Deploy karo

Computer par Node.js chahiye (https://nodejs.org).

```sh
npm install -g firebase-tools
firebase login
cd techfos-jira
./build.sh                                  # public/index.html banata hai
firebase use --add                          # apna techfos-jira project chuno
firebase deploy --only firestore:rules,hosting
```
Website khulegi: `https://techfos-jira.web.app` (aur `.firebaseapp.com`).

**Apna domain (jaise `jira.techfos.com`)**: Firebase console → **Hosting → Add custom domain** → jo DNS record (TXT/A) bataye wo apne domain provider (Hostinger, GoDaddy…) mein daalo. SSL (https) Firebase apne aap lagata hai.
Phir **Authentication → Settings → Authorized domains** mein `jira.techfos.com` add karo, warna Google login nahi chalega.

**Hostinger par hosting karni ho to**: `public/` folder ki dono files (`index.html`, `config.js`) apne domain ke `public_html` mein upload karo. Rules phir bhi `firebase deploy --only firestore:rules` se deploy karne hain, aur domain ko Authorized domains mein add karna hai.

## 3. Pehli baar chalana

1. Website kholo → **Create account** → apna naam, email, password.
2. "Create your workspace" → naam `Techfos` → aap **Admin** ban jaoge (sirf pehla vyakti).
3. **People → Add people** → team ka email + role (Admin / Member / Viewer) → **Invite**. Ek message copy ho jata hai — WhatsApp/email par bhej do.
4. Wo log website kholte hain, usi email se account banate hain, email verify karte hain → seedha team mein aa jaate hain.
5. Jinhe invite nahi kiya, wo "Request access" karte hain → aapko **People** mein **Approve / Decline** dikhega.
6. Sirf company email walon ko aane dena ho: **People → Workspace settings → Allowed email domain** = `techfos.com`.

---

## Data kaise handle hota hai

### Kahan rehta hai
- Saara data **Google Cloud Firestore** (aapke apne Firebase project) mein, aapke chune hue region (Mumbai) mein. Na hamare paas, na kisi teesre ke paas.
- Passwords **Firebase Authentication** rakhta hai (Google ka secure system). App ke database mein koi password nahi jata.
- Har browser mein ek offline copy (cache) bhi rehti hai, taaki net jaane par bhi app khule; net aate hi sync ho jata hai.

### Database ki "collections" (tables)
| Collection | Kya hai |
|---|---|
| `config/workspace` | Workspace ka naam, owner, allowed domain |
| `members` | Har vyakti: naam, email, role (admin/member/viewer), status (active/pending/removed) |
| `invites` | Bheje gaye invites (email → role) |
| `projects` | Projects: key, naam, lead, Scrum/Kanban, board ke columns |
| `issues` | Har kaam: type, summary, description, status, assignee, priority, sprint, epic, labels, dates, sub-tasks, links, work log |
| `sprints` | Sprints: naam, goal, dates, state, velocity |
| `comments` | Comments aur @mentions |
| `history` | Kisne kab kya badla (audit trail) |
| `filters` | Saved filters |

### Kaun kya kar sakta hai (server par lagta hai — `firestore.rules`)
- **Bina login**: kuch nahi dikhta.
- **Pending / hata diya gaya**: sirf apna status; koi project ya issue nahi.
- **Viewer**: sab padh sakta hai, comment kar sakta hai; issue nahi bana/badal sakta.
- **Member**: issues, sprints banana/badalna; apna profile badalna.
- **Admin**: upar ka sab + projects banana/mitana, logon ko approve/remove, roles badalna, workspace settings.
- Koi khud ko admin nahi bana sakta, kisi aur ke naam se comment nahi kar sakta, dusre ka comment nahi badal sakta.
- Ye 46 automatic tests se jaanch kiya gaya hai (`tests/`).

### Backup
- **Har admin**: People → Workspace settings → **Download backup (JSON)** — poora data ek file mein. Hafte mein ek baar le lo.
- **Automatic (Blaze plan)**: Google Cloud mein roz ka Firestore export lagwa sakte ho:
  `gcloud firestore export gs://<bucket>/backups/$(date +%F)` (Cloud Scheduler se roz).
- Firestore khud data ko kai jagah copy karke rakhta hai; server kharab hone se data nahi jaata.

### Kharcha aur limits (Spark free plan)
- Roz 50,000 reads, 20,000 writes, 1 GB data — 20–30 logon ki team ke liye kaafi.
- Har user jab app kholta hai, saare issues ek baar padhe jaate hain (har issue = 1 read). 2,000 issues × 25 log = ~50,000 reads/din. Isse zyada ho to **Blaze (pay-as-you-go)** plan — lagbhag ₹5 per 1 lakh reads.
- Firebase console → **Usage** mein roz ka use dikhta hai. Budget alert zaroor lagao.

### Privacy
- Team ke sab members ek dusre ka naam aur email dekh sakte hain (assign/mention ke liye).
- Kisi member ko hataane par wo turant kuch nahi dekh paata, aur uske khule kaam "Unassigned" ho jaate hain.

## Update kaise karein
Code badlo (`src/techfos-jira.html`) → `./build.sh` → `firebase deploy --only hosting`. Users ko bas page reload karna hai.
