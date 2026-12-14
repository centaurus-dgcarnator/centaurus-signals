---
seq:           "03"
title:         "Hidden traffic counter — GoatCounter"
date:          2026-11-27
author:        Centaurus
reading_time:  5
image:         /assets/img/posts/03.png
image_alt:     Hidden counter diagram
image_caption: GoatCounter — privacy-friendly, no cookies, no badge.
published_on:  ["X", "Telegram", "Discord"]
github_only:   false
tag_url:       ""
tags:          [analytics, privacy, goatcounter, centaurus]
description:   How the hidden traffic counter was set up on the site.
---

# Hidden traffic counter — GoatCounter

This post explains how the hidden traffic counter was set up. I want to see **how many** people come to the site, from where, and what they read — but without showing anything to the visitor and without sending their data to Google, Meta or any other ad-driven platform.

## Requirements
1. The visitor **does not** see a badge, logo, cookie banner, or ".analytics".
2. The stats are visible **only to me**, via login.
3. **Privacy-friendly**: no cookies, no fingerprinting.
4. Free, open source, without running my own server.

## Why GoatCounter
GoatCounter is an open-source counter that doesn't use cookies, doesn't appear anywhere on the visitor's side, and has a free hosted tier. More at goatcounter.com.
