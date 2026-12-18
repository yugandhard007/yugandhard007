<h1 align="center">Yugandhar Dhande</h1>
<h3 align="center">Founding AI/ML Engineer at OWNE Intelligence · Computer Vision & OCR · AI Agent Evaluation</h3>

<p align="center">
  I build detection and OCR systems on Google Cloud and lead a team of interns.<br/>
  In my open-source projects, I test what happens when an agent issues a bad refund, misses a source or writes the wrong query.
</p>

<p align="center">
  <a href="https://yugandhard007.github.io/"><img src="https://img.shields.io/badge/Portfolio-yugandhard007.github.io-111827?style=for-the-badge&logo=googlechrome&logoColor=white"/></a>
  <a href="https://calendly.com/yugandhar-dhande-ds"><img src="https://img.shields.io/badge/Book_a_call-006BFF?style=for-the-badge&logo=calendly&logoColor=white"/></a>
  <a href="https://www.linkedin.com/in/yugandhar-dhande/"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"/></a>
  <a href="mailto:yugandhar.dhande.ds@gmail.com"><img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white"/></a>
  <img src="https://img.shields.io/badge/Pune,_India-555?style=for-the-badge&logo=googlemaps&logoColor=white"/>
</p>

[View my résumé (PDF)](https://yugandhard007.github.io/assets/Yugandhar-Dhande-Resume.pdf) · [Explore all projects](https://yugandhard007.github.io/#projects)

### Selected engineering work

| Project | What I tested |
|---|---|
| [LLM Evals Toolkit](https://github.com/yugandhard007/llm-evals-toolkit) | A scripted support agent made four invalid refund calls. After the fix, all 24 tool checks passed. Only 13 cases passed every check, so the release stayed blocked. [See why](https://yugandhard007.github.io/projects/llm-evals-toolkit.html) |
| [Licence plate blurring](https://github.com/yugandhard007/license-plate-privacy-blurring) | A missed plate exposes information. I lowered the confidence threshold to 0.10 to reach about 94% recall, accepting some extra blur. [See the trade-off](https://yugandhard007.github.io/projects/license-plate-blurring.html) |
| [Sales Report Auditor](https://yugandhard007.github.io/#product) | I repaired three false positives in [SQL Query Environment](https://github.com/yugandhard007/sql-query-env). Its feedback loop inspired my [reporting skill on Agensi](https://www.agensi.io/skills/sales-report-auditor-for-csv-and-sql). On UCI Online Retail, requiring a customer ID excluded 22.53% of November 2011 net sales. [Try the comparison](https://yugandhard007.github.io/) · [Sample PDF](https://yugandhard007.github.io/assets/sales-audit-report.pdf) |
| [AI Tutor](https://github.com/yugandhard007/ai-tutor-rag-app) | An LLM judge gave full credit on 47/57 questions versus 36/57 with one retrieval pass. Median latency rose from 3.9 to 7.5 seconds across all 60 questions. [Evaluation](https://yugandhard007.github.io/projects/ai-tutor-rag.html) |
| [Bug-fixing agent](https://github.com/yugandhard007/bug-fixing-agent) | Claude Sonnet solved 20 core and 12 harder synthetic Python tasks against hidden tests. [Benchmark](https://yugandhard007.github.io/projects/bug-fixing-agent.html) |
| [Inventory planning on AWS](https://github.com/yugandhard007/inventory-agent-aws) | In a 365-day simulation with 40 synthetic products, the policy held 78% less inventory by value and filled 99.7% of demand versus 99.6% for the baseline. [Back-test](https://yugandhard007.github.io/projects/inventory-agent-aws.html) |

### Background

- **M.Tech in Data Science, IIT Palakkad.**
- At Mindrift (Toloka), I designed and evaluated examples of how AI agents use tools across multiple steps.
- As an Assistant Professor, I taught machine learning, deep learning and computer vision, and won a ₹1 lakh AI research grant.

### More projects and tools

<details>
<summary><b>AI agents, guardrails and retrieval</b></summary>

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

</details>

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

<details>
<summary><b>Tech stack</b></summary>

**Agents & LLMs:** LangGraph · Strands Agents · MCP · A2A · OpenAI / Claude APIs · AWS Bedrock & AgentCore · RAG (Milvus, ChromaDB, hybrid BM25 + dense) · LLM-as-judge evals · OpenTelemetry · guardrails

**Computer vision:** YOLOv8 / YOLO11 · Faster / Mask R-CNN · DETR · ByteTrack · U-Net · OpenCV · ONNX / TensorRT

**ML & deep learning:** PyTorch · TensorFlow / Keras · Transformers · scikit-learn · LightGBM · XGBoost · Optuna · statsmodels · pandas · SQL

**MLOps & cloud:** AWS (Lambda, ECS Fargate, API Gateway, CloudFormation, Terraform) · GCP (GKE, Cloud Run, Vertex AI) · Docker · GitHub Actions · FastAPI

</details>

---
<p align="center"><i>Open to AI/ML Engineer and Applied Scientist roles. The quickest way to reach me is <a href="https://calendly.com/yugandhar-dhande-ds">a short call</a>, email or LinkedIn.</i></p>
