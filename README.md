Patch / Fix pack for centaurus-signals
Αυτός ο φάκελος περιέχει τα αρχεία που λείπουν ή πρέπει να αλλαχτούν στο repo
για να λειτουργήσει πλήρως το site. Δεν είναι ολόκληρο το site — είναι μόνο τα
"συμπληρώματα".
Τι περιέχει και πού πηγαίνει
Αρχείο στο patch	Πού πηγαίνει στο repo	Ενέργεια
`assets/img/icons/logo.png`	`assets/img/icons/logo.png`	Πρόσθεσε (λείπει)
`assets/img/posts/01.png` … `04.png`	`assets/img/posts/`	Πρόσθεσε (λείπουν)
`scripts/new_post.sh`	`scripts/new_post.sh`	Πρόσθεσε (λείπει)
`_layouts/post.html`	`_layouts/post.html`	Αντικατέστησε (νέο: υποστήριξη βίντεο + tag_url + reading_time)
`_includes/post-card.html`	`_includes/post-card.html`	Αντικατέστησε (νέο: play overlay για βίντεο)
`assets/css/style.patch.css`	(το περιεχόμενό του)	Πρόσθεσε στο ΤΕΛΟΣ του `assets/css/style.css` (δεν αντικαθιστά)
`README.md`	`README.md`	Αντικατέστησε (πλήρης, με απλές οδηγίες)
Πώς να το εφαρμόσεις (με git)
```bash
# 1. Clone το repo (αν δεν το έχεις ήδη)
git clone https://github.com/centaurus-dgcarnator/centaurus-signals.git
cd centaurus-signals

# 2. Δημιούργησε φακέλους που λείπουν
mkdir -p assets/img/icons assets/img/posts scripts

# 3. Αντίγραψε τα αρχεία από το patch pack:
#    (θέσε το path στο δικό σου σύστημα — π.χ. /Users/you/Downloads/centaurus-signals-patch/)
PATCH=/path/to/centaurus-signals-patch

cp "$PATCH/assets/img/icons/logo.png"        assets/img/icons/logo.png
cp "$PATCH/assets/img/posts/01.png"          assets/img/posts/01.png
cp "$PATCH/assets/img/posts/02.png"          assets/img/posts/02.png
cp "$PATCH/assets/img/posts/03.png"          assets/img/posts/03.png
cp "$PATCH/assets/img/posts/04.png"          assets/img/posts/04.png
cp "$PATCH/scripts/new_post.sh"              scripts/new_post.sh
chmod +x scripts/new_post.sh
cp "$PATCH/_layouts/post.html"               _layouts/post.html
cp "$PATCH/_includes/post-card.html"         _includes/post-card.html
cp "$PATCH/README.md"                         README.md

# 4. Πρόσθεσε το CSS patch στο τέλος του style.css:
cat "$PATCH/assets/css/style.patch.css" >> assets/css/style.css

# 5. Commit + push
git add .
git commit -m "Patch: add missing images, helper script, video support, full README"
git push
```
Σε ~30 δευτερόλεπτα το site είναι πλήρως λειτουργικό.
Πώς να το εφαρμόσεις (μέσω GitHub web)
Πήγαινε στο repo: https://github.com/centaurus-dgcarnator/centaurus-signals
Για κάθε αρχείο/φάκελο που λείπει, κάνε Add file → Upload files.
Για τα αρχεία που πρέπει να αντικατασταθούν (_layouts/post.html, _includes/post-card.html, README.md):
κάνε κλικ στο αρχείο → Edit → σβήσε το περιεχόμενο → επικόλλησε το νέο → Commit.
Για το CSS: άνοιξε το `assets/css/style.css` → πήγαινε στο τέλος → επικόλλησε το περιεχόμενο
του `style.patch.css` → Commit.
Για τις εικόνες: ανέβασέ τες στους σωστούς φακέλους (δημιούργησε τους φακέλους αν λείπουν).
Τι ΔΕΝ κάνει αυτό το patch
Δεν δημιουργεί τον GoatCounter λογαριασμό — πρέπει να τον κάνεις εσύ στο
https://www.goatcounter.com/signup (δες README.md § "Κρυφός μετρητής").
Δεν αντικαθιστά τις δικές σου (πραγματικές) εικόνες των posts 01-04 — αυτές είναι
placeholders. Όταν έχεις τις δικές σου, απλά αντικατέστησέ τες με το ίδιο όνομα.
