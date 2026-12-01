---
seq:           "03"
title:         "Κρυφός μετρητής επισκεψιμότητας — GoatCounter"
date:          2026-11-27
author:        Centaurus
reading_time:  5
image:         /assets/img/posts/03.png
image_alt:     Σχήμα κρυφού μετρητή
image_caption: GoatCounter — privacy-friendly, χωρίς cookies, χωρίς badge.
published_on:  ["X", "Telegram", "Discord"]
github_only:   false
tag_url:       ""
tags:          [analytics, privacy, goatcounter, centaurus]
description:   Πώς στήθηκε ο κρυφός μετρητής επισκεψιμότητας στο site.
---

# Κρυφός μετρητής επισκεψιμότητας — GoatCounter

Αυτή η ανάρτηση εξηγεί πώς στήθηκε ο κρυφός μετρητής επισκεψιμότητας. Θέλω να βλέπω **πόσοι** έρχονται στο site, από πού, και τι διαβάζουν — αλλά χωρίς να φαίνεται τίποτα στον επισκέπτη και χωρίς να στέλνω τα δεδομένα του σε Google, Meta ή άλλη πλατφόρμα με διαφημίσεις.

## Απαιτήσεις
1. Ο επισκέπτης **δεν** βλέπει badge, λογότυπο, cookie banner, ή «.analytics».
2. Τα στατιστικά τα βλέπω **μόνο εγώ**, μέσω login.
3. **Privacy-friendly**: χωρίς cookies, χωρίς fingerprinting.
4. Δωρεάν, ανοιχτού κώδικα, χωρίς να τρέχω δικό μου server.

## Γιατί GoatCounter
Το GoatCounter είναι ένας ανοιχτού κώδικα μετρητής που δεν χρησιμοποιεί cookies, δεν εμφανίζεται πουθενά στον επισκέπτη, και έχει δωρεάν hosted tier. Περισσότερα στο goatcounter.com.
