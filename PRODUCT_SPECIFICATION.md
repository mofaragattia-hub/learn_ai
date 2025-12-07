# Product Specification: LevelUp AI

**Version:** 1.0  
**Date:** December 7, 2025  
**Status:** Draft

---

## 1. App Identity

### **App Name**
**LevelUp AI**  
*Tagline: Master AI Tools & Automation in Minutes.*

### **Logo Concept**
*   **Symbol:** An abstract "Up" arrow composed of digital circuit nodes or a stylized lightning bolt merging with a book/page.
*   **Style:** Minimalist, modern, geometric.
*   **Color primary:** Electric Indigo (#6366f1).

### **Visual Identity**
*   **Theme:** "Future Clear". A clean, white/light-gray background with high-contrast text and vibrant accent colors (Indigo and Teal) to represent technology and growth.
*   **Vibe:** Professional, approachable, educational, and empowering.

---

## 2. Short App Description

**LevelUp AI** is a pocket guide and toolkit designed to bridge the gap between complex AI technologies and daily productivity. It doesn't just list tools; it teaches users *how* to use them effectively through practical, real-world scenarios.

**Why it’s useful:**  
Most people know AI exists but don't know exactly when or how to use it. LevelUp AI provides the "missing manual" with copy-paste prompts, step-by-step automation guides, and concrete examples.

**Target Users:**
*   **Students:** For research, study plans, and summarization.
*   **Office Workers:** For emails, reports, and data formatting.
*   **Programmers:** For code debugging, refactoring, and documentation.
*   **Content Creators:** For captions, ideas, and SEO.
*   **Small Businesses:** For customer support, marketing, and operations.

---

## 3. Main Features

1.  **AI Tool Library:** A curated, non-overwhelming list of the best tools, explained simply (e.g., "Use this for images", "Use this for data").
2.  **Prompt Generator:** A library of high-quality, copy-ready prompts categorized by user role.
3.  **Automation Blueprints:** Step-by-step guides for connecting apps (e.g., "Save Gmail attachments to Google Drive using n8n").
4.  **Real-World Use Cases:** detailed "Recipes" for solving specific problems (Problem -> Solution -> Workflow).
5.  **Before/After Showcase:** Static visual examples showing raw input vs. AI-enhanced output.
6.  **"Try Now" Integration:** Direct links to open the tools deep-linked where possible.

---

## 4. List of Included Tools

*   **ChatGPT (OpenAI):** General text generation & reasoning.
*   **Gemini (Google):** Multimodal tasks (Vision, deep integration).
*   **Claude (Anthropic):** Nuanced writing and coding.
*   **Perplexity:** Real-time research and citation.
*   **n8n:** Workflow automation (connecting apps).
*   **Notion AI:** Document organization and editing.
*   **Midjourney / DALL-E 3:** Image generation.
*   **Otter.ai:** Meeting transcription.

---

## 5. 20 Fully Written Use Cases

### **[Student] 1. Summarize Academic Papers**
*   **Problem:** Long, complex PDF research papers are hard to digest quickly.
*   **Tool:** Gemini / ChatGPT (with file upload).
*   **Example:** A 20-page biology paper on enzymes.
*   **Workflow:** Upload PDF -> Paste Prompt -> Read Bullet Points.
*   **Prompt:** "Summarize this paper into 5 key findings. Explain the methodology used and the final conclusion in simple terms for a generic audience."

### **[Student] 2. Create a Study Plan**
*   **Problem:** Overwhelmed by syllabus before finals.
*   **Tool:** ChatGPT.
*   **Example:** 2 weeks to study Calculus 101.
*   **Workflow:** Input topics & dates -> Get calendar.
*   **Prompt:** "I have 2 weeks to study for a Calculus exam covering Limits, Derivatives, and Integrals. Create a daily study schedule for me, including break days and review sessions."

### **[Student] 3. Explain Complex Concepts**
*   **Problem:** Cannot understand a specific textbook paragraph.
*   **Tool:** Perplexity / ChatGPT.
*   **Example:** Understanding "Quantum Entanglement".
*   **Workflow:** Paste text -> Ask for "Like I'm 5" explanation.
*   **Prompt:** "Explain 'Quantum Entanglement' to me as if I were a 12-year-old. Use an analogy involving everyday objects."

### **[Student] 4. Grammar & Style Check for Thesis**
*   **Problem:** academic writing needs to be formal and error-free.
*   **Tool:** Claude / Notion AI.
*   **Example:** Refining an introduction chapter.
*   **Workflow:** Paste text -> Ask for academic tone usage.
*   **Prompt:** "Proofread the following text. Fix grammar errors and improve the tone to be more academic and formal. Do not change the meaning."

### **[Office] 5. Write a Professional Cold Email**
*   **Problem:** Need to reach out to a potential client without sounding spammy.
*   **Tool:** ChatGPT.
*   **Example:** Selling web design services.
*   **Workflow:** Define offer -> Generate email -> Send.
*   **Prompt:** "Write a short, professional cold email to a marketing manager offering web design services. Focus on how a faster site increases conversion. Keep it under 150 words."

### **[Office] 6. Summarize Meeting Notes**
*   **Problem:** Messy raw transcript from a Zoom meeting.
*   **Tool:** Otter.ai / Gemini.
*   **Example:** 1-hour strategy meeting.
*   **Workflow:** upload transcript -> Get Action Items.
*   **Prompt:** "Extract the top 3 decisions made and a list of all assigned action items (with owner names) from this transcript."

### **[Office] 7. Formatting Data for Reports**
*   **Problem:** You have a list of names and emails in a messy text block but need a CSV format.
*   **Tool:** ChatGPT.
*   **Example:** 50 leads in a paragraph.
*   **Workflow:** Paste messy text -> Ask for CSV.
*   **Prompt:** "Convert the following text into a CSV format with columns: Name, Email, Company. [Paste Text]"

### **[Office] 8. Excel Formula Generator**
*   **Problem:** Need a complex VLOOKUP or IF formula.
*   **Tool:** ChatGPT.
*   **Example:** Comparing two sales columns.
*   **Workflow:** Describe data layout -> Get formula -> Paste in Excel.
*   **Prompt:** "I have column A with Dates and Column B with Sales. Write an Excel formula to sum all sales where the date is in December 2024."

### **[Programmer] 9. Explain Code Snippet**
*   **Problem:** Inherited legacy code that isn't commented.
*   **Tool:** GitHub Copilot / ChatGPT.
*   **Example:** A complex Regex function.
*   **Workflow:** Highlight code -> "Explain this".
*   **Prompt:** "Explain what this Python function does line-by-line. Identify any potential edge cases it might miss."

### **[Programmer] 10. Generate Unit Tests**
*   **Problem:** Writing boilerplate test cases is tedious.
*   **Tool:** Claude / ChatGPT.
*   **Example:** Testing a user authentication function.
*   **Workflow:** Paste function -> Get Jest/PyTest code.
*   **Prompt:** "Write comprehensive unit tests for this function using [Framework Name]. Include happy paths and error handling cases."

### **[Programmer] 11. Refactor for Clean Code**
*   **Problem:** Code works but is messy and inefficient.
*   **Tool:** Claude.
*   **Example:** Nested if-else statements.
*   **Workflow:** Paste code -> Ask for optimization.
*   **Prompt:** "Refactor this code to make it more readable and efficient. Follow DRY principles."

### **[Programmer] 12. SQL Query Builder**
*   **Problem:** Need to join 3 tables and filter by date.
*   **Tool:** ChatGPT.
*   **Example:** User, Orders, and Products tables.
*   **Workflow:** Describe schema -> Get SQL.
*   **Prompt:** "Write a PostgreSQL query to select all users who purchased 'Product X' in the last 30 days. Tables: Users(id, email), Orders(user_id, product_id, date)."

### **[Business] 13. Handle Angry Customer Reviews**
*   **Problem:** Received a 1-star review and need a calm, professional reply.
*   **Tool:** ChatGPT.
*   **Example:** Delivery was late.
*   **Workflow:** Paste review -> Generate empathetic response.
*   **Prompt:** "Write a polite, empathetic response to this negative customer review about late delivery. Apologize and offer a 10% discount on the next order."

### **[Business] 14. Analyze Competitor Strategies**
*   **Problem:** Want to know what competitors are doing.
*   **Tool:** Perplexity.
*   **Example:** Coffee shop market in Seattle.
*   **Workflow:** Ask specifically about competitor pricing/ads.
*   **Prompt:** "Analyze the top 3 coffee shop chains in Seattle. What are their main marketing strategies and price points for a latte?"

### **[Business] 15. Draft a Job Description**
*   **Problem:** Need to hire a Social Media Manager quickly.
*   **Tool:** ChatGPT.
*   **Example:** Remote role, junior level.
*   **Workflow:** List requirements -> Generate description.
*   **Prompt:** "Write a fun and engaging job description for a Junior Social Media Manager (Remote). Key duties: Instagram Reels, community management. Perks: flexible hours."

### **[Creator] 16. Youtube Video Ideas Generator**
*   **Problem:** Creative block.
*   **Tool:** Gemini / ChatGPT.
*   **Example:** Tech review channel.
*   **Workflow:** Define niche -> Get 10 titles.
*   **Prompt:** "Give me 10 viral-potential YouTube video titles for a tech channel reviewing budget smartphones. Focus on 'hidden gems'."

### **[Creator] 17. SEO Optimization for Blog Post**
*   **Problem:** Great content but bad ranking.
*   **Tool:** ChatGPT / Jasper.
*   **Example:** Article about 'Vegan Recipes'.
*   **Workflow:** Paste article -> Ask for SEO keywords improvement.
*   **Prompt:** "Suggest 5 SEO-friendly titles for this blog post. Also, identify 5 LSI keywords I should include in the text for better ranking."

### **[Creator] 18. Generate Social Media Captions**
*   **Problem:** Have the photo, missing the text.
*   **Tool:** ChatGPT.
*   **Example:** Photo of a new workspace.
*   **Workflow:** Describe image -> Get caption options (Funny, Inspirational).
*   **Prompt:** "Write 3 Instagram captions for a photo of my messy but productive desk. 1) Funny, 2) Motivational, 3) Short question for engagement."

### **[Automation] 19. Email to Spreadsheet (n8n)**
*   **Problem:** Manually copying order details from email to Excel.
*   **Tool:** n8n.
*   **Example:** Orders arriving via Gmail.
*   **Workflow:** Gmail Trigger (On new email with subject "Order") -> Text Parser -> Google Sheets (Append Row).
*   **Prompt:** (N/A - This is a workflow blueprint).

### **[Automation] 20. Daily Digest to Slack (n8n)**
*   **Problem:** Too many news sources to check.
*   **Tool:** n8n.
*   **Example:** Tech news summary.
*   **Workflow:** RSS Feed Trigger (TechCrunch) -> Open AI (Summarize) -> Slack (Post Message to #news).
*   **Prompt:** (N/A - This is a workflow blueprint).

---

## 6. 50 Ready Prompts

### **Category: Students**
1.  "Create a mnemonic to help me remember [List of items]."
2.  "Convert this lecture transcript into a set of flashcards."
3.  "Suggest 3 topic ideas for my history essay on [Era]."
4.  "Check this paragraph for logical fallacies."
5.  "Translate this text from Spanish to English, maintaining a casual tone."
6.  "Simulate a job interview for a [Job Title] internship."
7.  "Provide a step-by-step solution to this math problem: [Insert equation]."
8.  "Summarize this book chapter in 3 sentences."
9.  "Find 5 academic sources related to [Topic]."
10. "Rewrite this sentence to be more concise."

### **Category: Office Employees**
11. "Draft an agenda for a 30-minute kickoff meeting about [Project]."
12. "Write a polite follow-up email to [Name] regarding [Subject], as I haven't heard back in a week."
13. "Create a structure for a quarterly performance review presentation."
14. "Summarize this long email chain into a single paragraph status update."
15. "Draft an out-of-office auto-reply message for my vacation from [Date] to [Date]."
16. "Suggest 5 ice-breaker questions for a team-building zoom call."
17. "Rewrite this feedback to be constructive rather than critical."
18. "Generate a checklist for organizing a corporate event."
19. "Convert these bullet points into a formal executive summary."
20. "Identify the main risks in this project plan description."

### **Category: Programmers**
21. "Convert this cURL request to a Python requests script."
22. "Write a Regular Expression (Regex) to validate a phone number."
23. "Explain the difference between [Concept A] and [Concept B] with code examples."
24. "Find the bug in this logic: [Paste Code]."
25. "Generate a .gitignore file for a Node.js project."
26. "Write a Dockerfile for a basic Flask application."
27. "Suggest a variable naming convention for this data structure."
28. "How can I optimize this database query for speed?"
29. "Write a JSON schema for a user profile object."
30. "Explain this error message: [Paste Error]."

### **Category: Small Business Owners**
31. "Draft a launch post for my new product [Product Name] for Facebook."
32. "Create a 7-day email marketing sequence for new subscribers."
33. "Analyze this sales data and tell me which day of the week performs best: [Data]."
34. "Write a script for a 30-second radio ad for my bakery."
35. "Suggest 5 ways to reduce costs for a delivery business."
36. "Draft a partnership proposal email to a local influencer."
37. "Create a FAQ section for my website based on these service details."
38. "Write a polite payment reminder for an overdue invoice."
39. "Generate a catchy slogan for a eco-friendly cleaning service."
40. "Outline a return policy for my online store."

### **Category: Content Creators**
41. "Rewrite this blog title to include power words."
42. "Generate a script for a TikTok video about [Topic] with a hook in the first 3 seconds."
43. "Create a content calendar for next week focusing on [Theme]."
44. "Suggest 5 contrasting colors for a thumbnail background."
45. "Write a Twitter thread summarizing this article."
46. "Give me 10 hashtags related to [Niche] with medium competition."
47. "Write a bio for my Instagram profile that highlights [Skill 1] and [Skill 2]."
48. "Suggest a call-to-action (CTA) for the end of this post."
49. "Turn this news headline into a meme idea."
50. "Draft a welcome message for my new Discord server members."

---

## 7. Full UX Design Description

### **Text-Based Wireframes**

1.  **Onboarding Screen**
    *   **Visual:** Large animated illustration of a human high-fiving a robot.
    *   **Text:** "Master AI in minutes, not days."
    *   **Action:** "Get Started" button (Floating, bottom center).

2.  **Home Screen**
    *   **Header:** Greeting + "What do you want to solve today?"
    *   **Search Bar:** "Search prompts, tools, or problems..."
    *   **Section 1: "Quick Start"** (Horizontal scroll) - Icons for Student, Dev, Business.
    *   **Section 2: "Featured Tool"** - Daily highlighted tool (e.g., n8n).
    *   **Section 3: "Trending Prompts"** - List of top 3 used prompts.

3.  **Categories Screen**
    *   **Layout:** Grid view.
    *   **Cards:** Big, colorful cards with icons (e.g., 🎓 Student, 💼 Business, 💻 Code).
    *   **Subtitle:** Number of prompts inside (e.g., "50+ Prompts").

4.  **Use Case Page (Detail)**
    *   **Header:** Title of use case (e.g., "Summarize PDF").
    *   **Tags:** #Student #Reading #Gemini.
    *   **Section: "The Problem"** - Brief text.
    *   **Section: "The Solution"** - Steps 1, 2, 3.
    *   **Action:** "Copy Prompt" button (Key CTA).
    *   **Visual:** "See Example" (Toggles a before/after modal).
    *   **Footer:** "Try Tool" (External Link).

5.  **Tools Details Page**
    *   **Header:** Tool Logo + Name.
    *   **Description:** 2-3 sentences.
    *   **Best For:** Bullet points.
    *   **Pricing:** Free / Paid indicators.
    *   **Link:** "Visit Website".

6.  **Settings**
    *   **Theme Toggle:** Dark/Light.
    *   **Favorites:** Saved prompts.
    *   **About:** App version & credits.

---

## 8. UI Style Guidelines

*   **Color Palette:**
    *   **Primary:** Indigo (`#6366f1`)
    *   **Secondary:** Teal (`#14b8a6`)
    *   **Background:** White (`#ffffff`) or Very Light Grey (`#f8fafc`)
    *   **Surface (Cards):** White with subtle drop shadow.
    *   **Text:** Slate 900 (`#0f172a`) for headings, Slate 600 (`#475569`) for body.
    *   **Dark Mode:** Deep Navy (`#0f172a`) background, Slate 800 cards.
    
*   **Typography:**
    *   **Font Family:** 'Inter' or 'Poppins' (Google Fonts).
    *   **Headings:** Bold, large letter spacing (-0.5).
    *   **Body:** Regular, 16px, readable line height (1.5).

*   **Card Design:**
    *   **Border Radius:** 16px.
    *   **Shadow:** Low elevation (`box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1)`).
    *   **Padding:** 16px.

*   **Components:**
    *   Buttons: Pill-shaped (Full rounded corners).
    *   Icons: Outline style (e.g., Heroicons).

---

## 9. App Flow Map

1.  **Splash** -> **Onboarding** -> **Home**
2.  **Home** -> Click **Category** -> **Category List** -> Click **Tip/Prompt** -> **Detail View**
3.  **Detail View** -> Copy Prompt -> **Success Toast**
4.  **Detail View** -> Click Tool Link -> **In-App Browser / External**
5.  **Home** -> **Search** -> **Search Results** -> **Detail View**
6.  **Home** -> **Saved** -> **List of Favorites**

---

## 10. Flutter Architecture

### **Folder Structure**

```
lib/
├── main.dart
├── app_theme.dart          # Colors & TextStyles
├── data/
│   ├── models/             # Data classes (JSON parsers)
│   ├── repositories/       # Data loaders (Asset bundle loaders)
│   └── static_data/        # (Optional) Hardcoded lists if not using JSON
├── logic/                  # BLoC / Providers
│   ├── theme_cubit.dart
│   └── content_cubit.dart  # Filter/Search logic
├── assets/
│   ├── data/               # JSON files (content)
│   └── images/             # Logos, icons
└── presentation/
    ├── common_widgets/     # Reusable UI (CustomCard, AppButton)
    ├── screens/
    │   ├── home_screen.dart
    │   ├── category_screen.dart
    │   ├── detail_screen.dart
    │   └── tools_list_screen.dart
    └── navigation/         # GoRouter setup
```

### **State Management**
*   **Approach:** `flutter_bloc` or `Riverpod`.
*   **Why:** Simple app but needs clean separation for filtering (e.g., "Filter by Student") and Search functionality.

---

## 11. Content Model (JSON Schemas)

**Tool Object**
```json
{
  "id": "tool_01",
  "name": "ChatGPT",
  "description": "An AI conversational agent...",
  "category": ["Text", "Coding"],
  "pricing": "Freemium",
  "website_url": "https://chat.openai.com",
  "icon_asset": "assets/icons/chatgpt.png"
}
```

**Prompt/Use Case Object**
```json
{
  "id": "uc_01",
  "title": "Summarize Academic Papers",
  "target_audience": "student",
  "tool_id": "tool_02",
  "problem_statement": "Long PDFs are hard to read.",
  "solution_steps": ["Upload PDF", "Paste Prompt", "Read"],
  "prompt_text": "Summarize this paper into 5 key findings...",
  "is_automation_workflow": false
}
```

---

## 12. Development Roadmap

### **v1: MVP (The Foundation)**
*   Static JSON content.
*   Home, Categories, and Details screens.
*   Copy-to-clipboard functionality.
*   Basic search.
*   Light/Dark mode.

### **v2: Advanced Content**
*   "Favorites" system (Save prompts locally using `shared_preferences` or `hive`).
*   Interactive Automation Guides (Checkboxes for steps).
*   Share prompt as image.

### **v3: Dynamic & Social**
*   Fetch content from a remote backend (Firebase).
*   User submissions (Suggest a prompt).
*   Community rating for prompts.
