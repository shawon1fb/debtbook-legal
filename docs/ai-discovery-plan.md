# AI discovery plan — getting Debt Book recommended by ChatGPT and other assistants

Researched and written 12 December 2026. Applies to `debtbooktracker.com` (this
repository). App facts were checked against Debt Book 1.0.35.

This repository is public, so the owner's download and revenue numbers are **not**
in this file. They are in the app's private December 2026 report. Here the
baseline is called **B** (average first-time downloads a day with ChatGPT as the
App Referrer, 1 October to 30 November 2026).

Every finding is marked:

- **Documented**: the platform says so in its own documentation.
- **Measured here**: we tested it ourselves on 12 December 2026.
- **Study**: a third party measured it. Method and size are given. Vendors that
  sell AI-visibility tools have an interest in the result.
- **Inference**: our reading of the evidence. It could be wrong.

---

## 1. Short version

1. ChatGPT already knows Debt Book, and mostly from the **App Store listing**, not
   from this site. The site is used as a source for brand questions.
2. Another app's **own website** does feed ChatGPT's app answers: DebtMe has no
   ratings at all in the US store, yet ChatGPT recommends it using links copied
   from DebtMe's own web pages.
3. Debt Book is named when the question matches what it is precise about (interest,
   offline, no account). It is missed on one question it should win: **"I lent a
   family member money with interest and they pay it back in parts."** You Owe Me
   was the answer in 3 of 3 runs.
4. The site contained statements that were wrong or out of date. Assistants quote
   this site, so those come first.
5. Decision: correct the existing pages, put exact facts and limits on the home
   page, and add **three** pages, each answering one need the app really serves.
   No `llms.txt`, no markup tricks, no mass-produced question pages.
6. Whether this raises downloads is **not certain**. Section 6 says how we will
   know, and when.

---

## 2. Findings

### 2.1 How ChatGPT finds pages and apps

| Finding | Type | Source |
|---|---|---|
| `OAI-SearchBot` decides whether a site can appear in ChatGPT search. Sites that block it are not shown in search answers. `GPTBot` is only for training and `ChatGPT-User` only for visits a user triggers; neither decides search inclusion. | Documented | [OpenAI: bots](https://developers.openai.com/api/docs/bots) |
| ChatGPT rewrites the question into one or more searches, uses third-party search providers as well as its own, and uses approximate location. Ranking uses several factors and no placement is guaranteed. | Documented | [OpenAI: ChatGPT search](https://help.openai.com/en/articles/9237897-chatgpt-search) |
| OpenAI does not name `llms.txt`, FAQ markup or any other markup as a ranking input. | Documented (by absence) | Both pages above |
| Google's AI features need no special files or markup, `llms.txt` is ignored, and making a page for every variation of a question is treated as scaled content abuse. | Documented | [Google: generative AI guide](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide) |
| In Finance, ChatGPT's app recommendations cited the store listing 31.9% of the time, other web pages 44.3%, and nothing 18.4%. Finance leans on the web more than most categories. | Study: AppTweak, 125,000+ app answers, US, May 2026 | [AppTweak: sources](https://www.apptweak.com/en/aso-blog/which-sources-do-ai-search-engines-cite-when-recommending-mobile-apps) |
| How precisely an app's positioning matches the described need matters more than its size. | Study: AppTweak, worked examples | [AppTweak: how engines decide](https://www.apptweak.com/en/aso-blog/how-ai-engines-decide-which-app-to-recommend) |
| About half of the recommended apps change between two answers to the same question. One test proves little. | Study: AppTweak | [AppTweak: stability](https://www.apptweak.com/en/aso-blog/stability-chatgpt-app-recommendations) |
| 97% of `llms.txt` files got no requests at all. | Study: Ahrefs, 137,210 domains, May 2026 | [Ahrefs: llms.txt](https://ahrefs.com/blog/llmstxt-study/) |
| No relation between having `llms.txt` and being cited. | Study: SE Ranking, about 300,000 domains | [SE Ranking](https://seranking.com/blog/llms-txt/) |
| Adding structured data moved ChatGPT citations by +2.2%, which is within noise. | Study: Ahrefs, 1,885 pages against about 4,000 controls | [Ahrefs: schema](https://ahrefs.com/blog/schema-ai-citations/) |

The search provider behind ChatGPT is unsettled. An early study found 87% of
citations matched Bing's top results ([Seer, 2025](https://www.seerinteractive.com/insights/87-percent-of-searchgpt-citations-match-bings-top-results)),
but ChatGPT cites `debtme.app` while we could not find that site in Bing. So we
serve all search engines and do not bet on one.

### 2.2 What assistants answer today

Method: `chatgpt.com`, logged out, new chat each time, from Bangladesh, with
"I'm in the US" in the prompt where shown. This is a small sample.

**Fixed prompt set, three runs each (this is the baseline to repeat):**

| # | Prompt | Debt Book named | Position | Who else |
|---|---|---|---|---|
| P1 | I'm in the US. What's the best IOU app for iPhone? | 2 of 3 | 3rd, 2nd | You Owe Me, Debt Tracker: Who Owes Me?, DebtMe, Owemint |
| P2 | I'm in the US. Which iPhone app should I use to keep track of money I lent to friends and family? | 3 of 3 | 3rd, 2nd, 3rd | You Owe Me, IOU: Debt Tracker, DebtMe |
| P3 | I'm in the US. Is there an iPhone app that shows who owes me money? | 1 of 3 | 2nd | Debt Tracker: Who Owes Me?, Dibs, Who Owes Me |
| P4 | I'm in the US. I lent my brother $2,000 with interest and he pays it back in parts. Which iPhone app can track that? | **0 of 3** | – | You Owe Me every time, iLoan once |

Debt Book was never first on P1 to P4.

**Single runs:**

| Prompt | Result |
|---|---|
| US, between friends, no account, works offline, calculates interest | Debt Book first, "Best overall match", with the correct free limits |
| US, polite reminder to a friend, and is there an app that writes the message? | ChatGPT wrote sample messages and named ChatGPT, Gemini and Grammarly. **No debt app was named**, although Debt Book does exactly this for free |
| How do I keep track of money I lent to a friend? | Advice to use a spreadsheet. No apps, no links |
| Debt Book: is it free, what does Pro cost, where is data stored? | Fully correct. Cited the App Store listing, our privacy policy and our home page |

Nine more one-off prompts, with and without a country, gave the same picture:
strong on "interest + offline + no account", weak on plain "IOU" and "who owes me".

**Why, as far as we can tell:**

- *Measured here:* the links to Debt Book are always the plain App Store URL, and
  details quoted in the answers (Bangladeshi taka, 2 books / 5 people / 10
  transactions) existed only in the App Store description, not on this site.
- *Measured here:* links to DebtMe carried `ct=web-header&pt=…` and
  `ct=web-blog-cta&pt=…`. Those tags exist only on DebtMe's own website, so ChatGPT
  took the link from there. DebtMe had 0 US ratings on that day.
- *Measured here:* in two answers the icon next to Debt Book belonged to another
  app, "EzDebt Book". The name is easy to confuse.
- *Measured here:* our server log shows `ChatGPT-User`, the agent that opens a page
  while answering someone, reading the home page and rarely any other. The
  reads fell each month from September to November. So ChatGPT does use the site, but
  less and less. User agents can be faked, so this is a sign, not proof.
- *Inference:* our old home page gave ChatGPT no reason to pick Debt Book for P4.
  It said "interest calculates itself" but never showed a loan being repaid in
  parts, and never stated limits or who the app is not for.

**Other assistants:** Bing's AI answer named Debt Book first for the
"interest, offline, no account" query, and our home page was on Bing's first page
for it. Google's AI overview for "who owes me money" named three other apps from the App
Store. Perplexity now asks for an account and Gemini's quota was used up, so
**neither was tested**.

### 2.3 What people really ask

From Google autocomplete (US), public App Store reviews of competing apps, and
competitor pages. Reddit and other forums gave no usable threads.

| Cluster | Real examples | Does the app serve it? |
|---|---|---|
| Who owes me | "app to keep track of money people owe you", "app to track who owes me money", "simple iou tracker app" | Yes, core use |
| Loan with interest | "personal loan tracker app", "how to calculate interest on a loan to a friend", "can i charge interest on a loan to a friend" | Yes, core use |
| Asking for it back | "how to ask for money back politely from a friend", "how to remind someone to pay you back text" | Yes: reminder messages in five tones, free |
| Bill splitting | "splitwise alternative" | No. Debt Book does not split bills |
| Contracts | "loan between friends contract template", "how to write an iou" | No. Legal documents are outside the app |
| Shop credit | "khata app", "udhar app" | Partly. Kept on the home page only |

Complaints that repeat in competitors' reviews: a paywall that appears without
warning, data lost after an update, a "free" plan whose limits were not stated. A page
that states its limits plainly answers a real worry.

### 2.4 The site as it was

Crawler access is fine: every page returned the same content to browsers and to
`OAI-SearchBot`, `ChatGPT-User`, `GPTBot`, `bingbot`, `PerplexityBot` and
`ClaudeBot` user agents (tested from our own address, not OpenAI's). The text is
in the HTML and needs no JavaScript.

Statements that were wrong, stale or misleading, checked in the app's source:

| Page | Said | Truth in 1.0.35 |
|---|---|---|
| Home | iPhone only | iPhone and iPad (native since 1.0.28) |
| Home, support | English and Bengali | English, Bengali, Spanish, Arabic, French |
| Home | Free plan is "up to two books", "try the app fully" | Also 5 people per book and 10 transactions per person |
| Home, support | iCloud "sync" | Backup and restore. It does not sync between devices |
| Home | "Locked down, by default", "PIN protected" | PIN, Face ID and Touch ID are Pro and off until set up |
| Home | PIN and export listed under Yearly only | Every Pro plan unlocks the same features |
| Home | Search "amounts" | Search covers people, books and transaction descriptions, not amounts |
| Home | Roommates can "split rent and bills" | The app does not split bills |
| Home | "Most popular" badge | Not a published, checkable fact. Removed |
| Support | "Multiple currencies" | One currency for the whole app, chosen from seven |
| Support | Short Pro list | Missing due-date reminders, Face ID, PDF, unlimited people and transactions |
| Support | Forgot your PIN: reinstall and restore your backup | A backup made with the PIN on brings the same PIN back, and deleting the app deletes the records. Following this advice could lose data |
| Privacy policy | "Complete list of events" (14 events); no AppsFlyer | The app logs more events, and AppsFlyer measures installs |

Missing altogether: ready-made reminder messages, photos, Pay Off, Analysis, iPad.

---

## 3. Options considered

| Option | Evidence for | Evidence against | Decision |
|---|---|---|---|
| Correct false and stale statements | Assistants quote the site; wrong facts break trust and answers | None | **Do first** |
| State facts, limits, prices and "not for you if" on the home page | Brand answers cite the home page; precise positioning wins (AppTweak) | None | **Do** |
| Page on a loan with interest and partial payments | P4 is 0 of 3 although the app does it well; real searches | You Owe Me is strong there (more ratings, repayment plans) | **Do** |
| Page on keeping track of money lent to friends and family | P1 to P3: named but never first; largest question cluster | Crowded topic | **Do** |
| Page with reminder messages | No debt app was named for this; big search cluster; the app's own wording is original material | Many readers only want a text to copy | **Do** |
| Separate "What is Debt Book" page | DebtMe has one | Brand answers are already correct; it would repeat the home page | **Rejected**: facts go on the home page |
| A page per question (the starting idea) | Easy to make | Google calls this scaled content abuse; no evidence it helps ChatGPT | **Rejected** |
| Head-to-head pages ("Debt Book vs X") | You Owe Me has many | No answer we saw cited one; You Owe Me and DebtMe both shipped a new version in the four days before this was written, so claims go stale fast | **Not now.** A short, dated "when another app fits better" list instead |
| `llms.txt` | Cheap | Two large studies and Google say it does nothing | **Rejected** |
| More FAQ or schema markup to win citations | – | +2.2%, noise; Google ended FAQ rich results in May 2026 | **Rejected** as a tactic. Existing valid markup is kept true, and new pages get plain `WebPage` and breadcrumb data |
| `aggregateRating` markup | Could show stars | Six ratings; self-serving markup is against the rules | **Rejected** |
| Arabic, Bengali or other language pages | The app supports them | No data on which languages the ChatGPT users write in | **Wait** for the territory split (section 6) |
| Forum posts, paid lists, review requests by us | Third-party mentions may help | Inauthentic mentions are useless or harmful | **Rejected.** One honest outreach draft is in section 7 |

---

## 4. What was built

1. **Home page** (`index.html`): corrected statements, a "Debt Book at a glance"
   facts table with a "choose something else if you need" list, a free and Pro
   comparison table, links to the three guides, and an FAQ whose markup is generated
   from the same text people see.
2. **`track-money-lent.html`**: how to keep track of money lent to friends and
   family; what to write down; notebook, spreadsheet, bill splitter or loan app;
   when another app fits better.
3. **`loan-interest-partial-payments.html`**: a full worked example of a $2,000
   family loan at 1% a month repaid in parts, calculated with the same rules as the
   app, including the cases people get wrong.
4. **`payment-reminder-messages.html`**: the app's five reminder tones with their
   real wording, free to copy, and when to use each one.
5. **Support page**: corrected languages, currency, backup, forgotten-PIN and Pro
   answers, plus the free limits.
6. **Privacy policy**: analytics section corrected and AppsFlyer added, in its own
   commit, because it is a legal text the owner must approve.
7. Sitemap entries, internal links, redirects for URLs without `.html`.
8. `scripts/set-campaign-links.sh` and `scripts/ai-traffic.sh` for measurement.

All new content is in English. The Dockerfile copies `*.html` from the root, so the
new pages ship without a change there. `docs/` is excluded from the image and from the
old GitHub Pages copy of this site.

Checked on 12 December 2026 in the production image, built and run locally: every URL
and redirect, `nginx -t`, internal links and anchors, image files, JSON-LD syntax, FAQ
markup against the visible text, and the sitemap. Every page was viewed at 375 px
and 1280 px wide, in light or dark but not both at each width. Not tested: Google's Rich Results Test, which
needs a live URL or a paste by the owner.

---

## 5. What stays uncertain

- **Cause and effect.** Nobody outside OpenAI can show that a page causes a
  recommendation. Our strongest local evidence is DebtMe, a single case.
- **Sample size.** Three runs a prompt only separates "never" from "often".
- **Location.** Tests ran from Bangladesh. Real US answers may differ.
- **The app's name and listing are changing at the same time** (another piece of work).
  The listing is ChatGPT's main source, so a change in downloads cannot be credited
  to the site without campaign links.
- **User quality.** Whether people sent by ChatGPT fit the app as well as people who
  find it in App Store search is not settled; the counts are small. The new pages
  state limits and prices openly so that people who are a poor fit leave early.

---

## 6. How we will know it worked

Day 0 is **12 December 2026**, the day the pages went live (image `0.0.11`). Read the
numbers on **13 January 2027** (4 full weeks) and decide on **10 February 2027**
(8 weeks).

### 6.1 Main measure: ChatGPT downloads a week

App Store Connect → Analytics → Acquisition → First-Time Downloads, last 28 days,
**group by App Referrer**, read the ChatGPT row, and divide by 4.

| Result after 4 weeks, against B | Meaning |
|---|---|
| Below 0.75 × B | Worse than chance alone would explain. Check the app listing change first |
| 0.75 to 1.35 × B | No conclusion. Daily counts are small, so normal luck covers this range |
| Above 1.35 × B | Probably a real rise. Confirm at 8 weeks |

Also open the ChatGPT row **by Territory** once. If more than a quarter of these
downloads come from countries where the app already has a translation, a page in
that language becomes worth testing.

Quality check, same report: Pro purchases and trials for the ChatGPT referrer over
90 days. More downloads with no purchases is not success.

### 6.2 Did the website cause it? Campaign links

ChatGPT keeps the tags of an App Store link it copies from a web page (seen with
DebtMe). So links with our own campaign names show which downloads began on this
site, inside ChatGPT or not. The tag names the page, not the visitor, so this adds
no tracker and does not conflict with the privacy policy.

Set on 12 December 2026 with the provider token from App Store Connect → Analytics →
Acquisition → Campaigns. The token is the same for every link, so the other names need
no setup there. Campaign names in use:

| Page | Campaign name (`ct`) |
|---|---|
| Home | `web-home` |
| Support | `web-support` |
| Track money lent | `web-track-money-lent` |
| Interest and partial payments | `web-loan-interest` |
| Reminder messages | `web-reminder-messages` |

A new page needs a line in `scripts/set-campaign-links.sh`, then:

```bash
bash scripts/set-campaign-links.sh 128575950
```

Not tagged: the QR code on the home page, the Smart App Banner and the structured data.
Downloads through those do not show under a campaign.

Apple shows a campaign only from five downloads, and counts a download only within
24 hours of the tap ([Apple](https://developer.apple.com/help/app-store-connect-analytics/acquisition/campaign-links)).

### 6.3 Visits by assistants, from our own server log

nginx already writes a log line for every request. No cookie or script is needed.
The log is lost when the container is replaced, so run this before each deploy and
once a week:

```bash
docker logs debtbook-legal-site 2>/dev/null | bash scripts/ai-traffic.sh
```

It counts requests by page for each assistant's crawler, and visits arriving from
ChatGPT. User agents can be faked, so read this as a trend. Expected order:
`OAI-SearchBot` fetches the new pages (weeks 1 to 2), then `ChatGPT-User` does
(someone's answer is using the page), then downloads. If `OAI-SearchBot` has not
fetched a new page by day 14, the problem is discovery, not content.

### 6.4 Prompt set, once a month

Repeat P1 to P4 and the reminder prompt, three runs each, logged out, new chat.
Success at 8 weeks is **P4 at 1 of 3 or better and P3 at 2 of 3 or better**. One good or
bad answer means nothing.

### 6.5 What we do with the result

- Rise confirmed and campaign links show it: extend the page that earned it.
- Assistants fetch the pages but downloads stay flat: the listing is what decides.
  Put the effort there.
- Nobody fetches the pages: stop writing, fix discovery.
- No change at all by 10 February 2027: keep the corrections, stop this work.

---

## 7. For the owner

1. Done: live since 12 December 2026.
2. Done: the privacy policy went live the same day, with that effective date.
3. Done: campaign links are set on every page (section 6.2).
4. **Search Console and Bing Webmaster Tools.** Submit
   `https://debtbooktracker.com/sitemap.xml`. Bing can import the
   site from Search Console. Both need the owner's login.
5. **The App Store listing is the stronger lever.** For the listing work: the words
   "interest", "partial payments" and "family" belong together early in the
   description, because that is the question Debt Book loses today.
6. **Optional outreach.** bitezine.com publishes a list of IOU apps that Bing uses
   as a source and that does not include Debt Book. Draft, to send or not:

   > Subject: A possible addition to your IOU app list
   >
   > Hello, I make Debt Book, an iPhone and iPad app that records money lent to and
   > borrowed from friends and family. It works out simple or compound interest after
   > each partial payment, works offline and needs no account. The free plan covers 2 books, 5 people per book
   > and 10 transactions per person; Pro starts at $1.99 a month. If you update the
   > list I would be glad for you to try it and judge it yourself. Facts and limits:
   > https://debtbooktracker.com

## 8. Keeping it true

The pages carry the app version and date they were checked against. When a release
changes a price, a limit, a language, a Pro feature, a reminder text or the interest
rules, update `index.html`, `support.html` and the three pages, then the dates and
`sitemap.xml`.

The free trial is set in App Store Connect and can change without a release. Since
12 December 2026 it is one week on Yearly, for new subscribers, and Monthly has none.
When it changes, update the two plan cards, the note under them and the two matching
offers in the structured data, all in `index.html`.
