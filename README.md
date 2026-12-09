<h1 align="center">Yugandhar Dhande</h1>
<h3 align="center">AI / ML Engineer · Agentic AI · Computer Vision · Applied ML</h3>

<p align="center">
  I build AI systems that hold up outside the notebook: agents with guardrails and evals,<br/>
  vision models that run on small hardware, and ML whose numbers survive a leakage check.
</p>

<p align="center">
  <!-- PORTFOLIO: replace the href below with the portfolio site URL once it is live, then remove this comment -->
  <a href="https://github.com/yugandhard007"><img src="https://img.shields.io/badge/Portfolio-coming_soon-111827?style=for-the-badge&logo=googlechrome&logoColor=white"/></a>
  <a href="https://calendly.com/yugandhar-dhande-ds"><img src="https://img.shields.io/badge/Book_a_call-006BFF?style=for-the-badge&logo=calendly&logoColor=white"/></a>
  <a href="https://www.linkedin.com/in/yugandhar-dhande/"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"/></a>
  <a href="mailto:yugandhar.dhande.ds@gmail.com"><img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white"/></a>
  <img src="https://img.shields.io/badge/Pune,_India-555?style=for-the-badge&logo=googlemaps&logoColor=white"/>
</p>

---

### About

- **Founding Engineer (AI/ML) at OWNE Intelligence FZCO**, building production computer-vision and AI systems from data to deployment.
- **M.Tech in Data Science, IIT Palakkad.**
- **Previously:** a freelance agentic-AI engineer (Mindrift / Toloka), designing and evaluating multi-step tool-use agent trajectories used to train and evaluate LLMs. Before that, an Assistant Professor teaching ML, deep learning and computer vision, who won a ₹1 lakh research grant for an AI project.
- **How I work:** every project here ships with a labelled test set, a baseline, and the numbers. Where a result was weaker than it first looked, the repo says so.

### Featured projects

| | Project | What it shows |
|---|---|---|
| 🧾 | **[ClaimSense: insurance-claims agent](https://github.com/yugandhard007/claimsense-insurance-claims-agent)** | LangGraph agent that settles motor claims end to end, from PDFs to policy clauses to payout to fraud score to human review. An adversarial suite of 41 edge-case claims found **9 rule errors**. All are fixed and covered by tests, and LLM faults contained went from 3/16 to **16/16**. |
| 📦 | **[Inventory planning agent on AWS](https://github.com/yugandhard007/inventory-agent-aws)** | Tool-calling agent backed by real inventory maths, running on ECS Fargate with CloudFormation and GitHub Actions (OIDC). A 365-day back-test gives the same fill rate (99.7%) with **78% less stock held**. |
| 🛡️ | **[Agent guardrails & observability](https://github.com/yugandhard007/agent-guardrails-observability)** | Every agent step is guarded and traced with OpenTelemetry. Attacks blocked rise from 33% to **92%** with **0** benign questions blocked, product-lookup accuracy from 64% to **98%**, and 15/15 injected model faults are caught. |
| 🎓 | **[AI tutor: agentic RAG](https://github.com/yugandhard007/ai-tutor-rag-app)** | Agent that decides when to search and what to read across the YOLO, Supervision and LangGraph docs. On 60 labelled questions, it is **+13 points more correct** than one-shot RAG. Hybrid BM25 and dense retrieval are benchmarked, and the README says where grounding still lags. |
| 🚗 | **[License-plate privacy blurring](https://github.com/yugandhard007/license-plate-privacy-blurring)** | YOLOv8n plate detector for edge cameras (test mAP@50 **0.90**, about 5.7 ms per image) with adaptive blur and a command-line anonymiser. Trained weights are included. |

<!-- FLAGSHIP: final five come from the flagship-projects shortlist; keep this table and the pinned repos in sync -->

### More agentic AI work

| Project | In one line |
|---|---|
| [E-commerce support agents (Bedrock AgentCore)](https://github.com/yugandhard007/ecommerce-support-agents) | A supervisor with 4 specialist agents built on Strands. Per-customer data isolation is enforced in code, not left to the model, and every write needs confirmation. There is a 53-case eval suite. |
| [Finance research agent](https://github.com/yugandhard007/finance-research-agent) | Equity research from SEC 10-K XBRL data. Every number comes from tested code. Validator catches **100%** of 108 injected faults, and the grounding check catches 97% of fabricated numbers. |
| [Research → write → verify multi-agent writer](https://github.com/yugandhard007/research-writer-multi-agent) | Three agents served over MCP. A claim verifier checks every factual claim against the research before the article ships. |
| [Travel planner agent](https://github.com/yugandhard007/travel-planner-agent) | 9 typed tools, hybrid RAG (hit@4 **0.95**), long-term user memory, and tools also served over MCP. |
| [Meeting notes agent](https://github.com/yugandhard007/meeting-summary-agent) | Every decision and action item must quote the transcript. Action-item precision **100%** on 12 labelled meetings, including Hinglish. |
| [Bug-fixing agent](https://github.com/yugandhard007/bug-fixing-agent) · [minicoder](https://github.com/yugandhard007/mini-coding-agent) | Test-driven coding agents, each with a 20-task seeded-bug benchmark and hidden tests. The bug-fixing agent solves **20/20**. |
| [Code generation agent](https://github.com/yugandhard007/code-generation-agent) · [Image generation agent](https://github.com/yugandhard007/image-generation-agent) | Serverless self-checking loops on AWS Bedrock: write, test and repair code; generate, critique and revise images. |
| [llm-evals-toolkit](https://github.com/yugandhard007/llm-evals-toolkit) | Eval harness that tests the judge itself: judge-vs-human calibration (TPR, TNR, kappa), bias-corrected pass rates, bootstrap confidence intervals and a CI release gate. |
| [Domain-specific RAG](https://github.com/yugandhard007/domain-specific-rag) · [SQL query environment](https://github.com/yugandhard007/sql-query-env) | Milvus RAG with refusal guardrails (MRR 0.80, hallucination 0.00). An RL environment for text-to-SQL agents with shaped rewards, live on Hugging Face Spaces. |

<details>
<summary><b>Computer vision</b></summary>

| Project | In one line |
|---|---|
| [Vehicle counting & tracking](https://github.com/yugandhard007/vehicle-counting-tracking-cv) | YOLOv8 + ByteTrack line-crossing counts on traffic video, with DETR compared |
| [Video action recognition](https://github.com/yugandhard007/video-action-recognition) | Key-frame selection + ConvLSTM/attention on EfficientNet features (0.88 val. accuracy, 10 classes) |
| [Ultrasound landmarks & segmentation](https://github.com/yugandhard007/ultrasound-landmark-segmentation) | Landmark regression and DUCKNet / U-Net segmentation |
| [Blood-cell detection](https://github.com/yugandhard007/wbc-detection-blood-smears) | Faster R-CNN vs YOLOv3 on blood smears |
</details>

<details>
<summary><b>Data science case studies</b></summary>

| Project | In one line |
|---|---|
| [Ad click (CTR) prediction](https://github.com/yugandhard007/ad-click-prediction) | Proved that user-CTR features leak (AUC 0.95 drops to 0.50 on future days). The leak-free blend reaches AUC 0.633 and 1.83× top-decile lift. |
| [IPL match analytics](https://github.com/yugandhard007/ipl-match-analytics) | Found that venue and strength features leaked the result. Once fixed, the pre-match outcome is close to a coin flip. |
| [CO₂ emissions by vehicle design](https://github.com/yugandhard007/co2-emission-analysis) | R² 0.905 on unseen car models. The claimed CVT saving shrinks from 80 to about 35 g/km once vehicle size is accounted for. |
| [Influencer campaign sales](https://github.com/yugandhard007/campaign-sales-prediction) | Ridge beat tuned boosting on all 15 folds. Every forecast ships with a verified 90% range. |
| [E-commerce marketing & sales](https://github.com/yugandhard007/ecommerce-marketing-sales-analysis) | Marketing ROI by month, customer concentration, and the finding that coupons don't lift basket size |
| [Company bankruptcy prediction](https://github.com/yugandhard007/company-bankruptcy-prediction) | Imbalanced classification with a Flask app (joint work with Ninad) |
</details>

### Tech stack

**Agents & LLMs:** LangGraph · Strands Agents · MCP · A2A · OpenAI / Claude APIs · AWS Bedrock & AgentCore · RAG (Milvus, ChromaDB, hybrid BM25 + dense) · LLM-as-judge evals · OpenTelemetry · guardrails
**Computer vision:** YOLOv8 / YOLO11 · Faster / Mask R-CNN · DETR · ByteTrack · U-Net · OpenCV · ONNX / TensorRT
**ML & deep learning:** PyTorch · TensorFlow / Keras · Transformers · scikit-learn · LightGBM · XGBoost · Optuna · statsmodels · pandas · SQL
**MLOps & cloud:** AWS (Lambda, ECS Fargate, API Gateway, CloudFormation, Terraform) · GCP (GKE, Cloud Run, Vertex AI) · Docker · GitHub Actions · FastAPI

---
<p align="center"><i>Open to AI/ML Engineer and Applied Scientist roles. The quickest way to reach me is <a href="https://calendly.com/yugandhar-dhande-ds">a 30-minute call</a>, email or LinkedIn.</i></p>
