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
| 📏 | **[llm-evals-toolkit](https://github.com/yugandhard007/llm-evals-toolkit)** | Tests LLM agents the way software gets tested. Code scorers run first, then an LLM judge that is **itself calibrated against human labels** (TPR, TNR, Cohen's kappa). Pass rates come with bootstrap confidence intervals and paired significance tests, and a release gate runs in CI. |
| 🎓 | **[AI tutor: agentic RAG](https://github.com/yugandhard007/ai-tutor-rag-app)** | Agent that decides when to search and what to read across the YOLO, Supervision and LangGraph docs, and cites its sources. On a 60-question labelled set it is **0.91 correct vs 0.78** for one-shot RAG. A benchmark of hybrid BM25 + dense retrieval reaches hit@6 0.91. |
| 🛠️ | **[Bug-fixing agent](https://github.com/yugandhard007/bug-fixing-agent)** | Test-driven repair agent that reproduces, localises, patches and re-tests in a sandbox. It solves **20/20** seeded-bug tasks scored on hidden tests, with **0** overfit fixes, about 5 steps and 6.8k tokens per task. |
| 📦 | **[Inventory planning agent on AWS](https://github.com/yugandhard007/inventory-agent-aws)** | Every number comes from tools (safety stock, reorder point, EOQ), not the model. It runs FastAPI + Gradio on ECS Fargate with CloudFormation and an OIDC deploy from GitHub Actions. A 365-day back-test gives the same fill rate (99.7%) with **78% less stock held**. |
| 🚗 | **[License-plate privacy blurring](https://github.com/yugandhard007/license-plate-privacy-blurring)** | YOLOv8n plate detector with adaptive blur for anonymising street imagery, trained after a data audit removed 1,197 unlabelled images and 288 orphan labels. Test mAP@50 is **0.90**, at about 5.7 ms per image with 3.0M parameters. Trained weights are included. |

### More agentic AI work

| Project | In one line |
|---|---|
| [Agent guardrails & observability](https://github.com/yugandhard007/agent-guardrails-observability) | Guards and OpenTelemetry tracing at every agent step. It blocks **92%** of 52 attacks and **0** of 57 benign questions, and catches 15/15 injected model faults. |
| [ClaimSense: insurance-claims agent](https://github.com/yugandhard007/claimsense-insurance-claims-agent) | LangGraph claims agent with human-in-the-loop routing. An adversarial suite of 41 edge cases found 9 rule bugs; all are fixed (32/41 → **41/41**), and LLM faults contained went from 3/16 to 16/16. |
| [Finance research agent](https://github.com/yugandhard007/finance-research-agent) | Equity research from SEC 10-K XBRL data, with every number from tested code. It catches **108/108** injected faults and 97% of fabricated numbers. |
| [E-commerce support agents (Bedrock AgentCore)](https://github.com/yugandhard007/ecommerce-support-agents) | A supervisor with 4 specialist agents. Per-customer data isolation is enforced in code, every write needs confirmation, and there is a 53-case eval suite. |
| [Meeting notes agent](https://github.com/yugandhard007/meeting-summary-agent) · [Travel planner agent](https://github.com/yugandhard007/travel-planner-agent) | Quote-checked action items (**100%** precision on 12 labelled meetings) · hybrid RAG (hit@4 0.95) + MCP tools + user memory |
| [Research → write → verify writer](https://github.com/yugandhard007/research-writer-multi-agent) · [minicoder](https://github.com/yugandhard007/mini-coding-agent) | Three MCP agents with a claim verifier · a compact coding agent with a 20-task hidden-test benchmark |
| [Code generation agent](https://github.com/yugandhard007/code-generation-agent) · [Image generation agent](https://github.com/yugandhard007/image-generation-agent) | Serverless self-checking loops on AWS Bedrock: write, test and repair code; generate, critique and revise images |
| [Domain-specific RAG](https://github.com/yugandhard007/domain-specific-rag) · [SQL query environment](https://github.com/yugandhard007/sql-query-env) | Milvus RAG with refusal guardrails (MRR 0.80, hallucination 0.00) · RL environment for text-to-SQL agents, live on Hugging Face Spaces |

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
<p align="center"><i>Open to AI/ML Engineer and Applied Scientist roles. The quickest way to reach me is <a href="https://calendly.com/yugandhar-dhande-ds">a short call</a>, email or LinkedIn.</i></p>
