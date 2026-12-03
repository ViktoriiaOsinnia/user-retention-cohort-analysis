# User Retention Cohort Analysis

Cohort retention analysis tracking weekly email engagement and site visit dynamics across 53 weekly registration cohorts to identify onboarding drop-offs and long-term user retention trends.

🔗 Links: [Tableau Dashboard](https://public.tableau.com/views/CohortAnalysis_17885336026460/Dashboard1?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link) • [Project Documentation](https://docs.google.com/document/d/1xUsbYX7524T61ZWo6xkbXLjyq8I7RRPNbNJ_27xaMbU/edit?tab=t.0)

---

### 🛠 Tech Stack & Methodology
* **SQL (Google BigQuery):** Joined user account, session, and email visit tables (`account`, `account_session`, `session`, `email_visit`) and reconstructed exact event timestamps using `DATE_ADD()` to map user registration dates against subsequent email-driven visits.
* **Tableau:** Built an interactive weekly cohort retention heatmap visualizing engagement rates across cohorts (Week 1–Week 53) and tracking retention decay over time.

---

### 📊 Key Findings
* **Rapid engagement decay within the first month:** Initial Week 1 email engagement averages only ~10% (ranging from 8.4% to 13.6%) and drops to near zero by Week 5, with no upward retention trend across all 53 registration cohorts.

---

### 💡 Business Recommendations
* **Optimize welcome flows and introduce post-month-one re-engagement:** Accelerate welcome email delivery with stronger subject lines and deliverability checks to lift Week 1 activation, and segment active vs. inactive users after Week 4 with targeted re-engagement campaigns.

---

### 📁 Repository Structure
```text
user-retention-cohort-analysis/
├── README.md               # Project overview, cohort findings, recommendations & Tableau link
└── cohort_analysis.sql     # BigQuery SQL query extracting cohort registration and email visit dates
