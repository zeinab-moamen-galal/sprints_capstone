# Sprints Learner Success & Support Agent

A reproducible local capstone prototype using the supplied synthetic learner dataset. See docs/PROJECT_CHARTER.md and the evaluation report.

## Run without Docker
Python 3.12 recommended. From the repository root:
```sh
python -m venv .venv
# Windows: .venv\Scripts\activate
# Linux/macOS: source .venv/bin/activate
pip install -r requirements.txt
python scripts/eda.py
python scripts/train_pytorch.py
python scripts/nlp_pipeline.py
python tests/test_agent.py
python scripts/verify.py
python scripts/api.py
```
The EDA setup rebuilds synthetic tables and clears existing demo tickets. Never use it on a live database.

## n8n
Run `docker compose up --build`, then open http://localhost:5678, complete local owner setup and import `n8n_workflows/learner_success_agent.json`. In the editor choose Test workflow and send a POST to `http://localhost:5678/webhook-test/learner-success`; publish/activate to use `/webhook/learner-success`. The HTTP Request node calls the agent container. If n8n is running without Docker, replace the node URL with `http://localhost:8000/analyze`.
Example:
```sh
curl -X POST http://localhost:5678/webhook/learner-success -H "Content-Type: application/json" -d '{"learner_id":"LRN-1002","message":"Please explain SQL joins and relational tables"}'
curl -X POST http://localhost:5678/webhook/learner-success -H "Content-Type: application/json" -d '{"learner_id":"LRN-1003","message":"This is the worst experience, I need help with PyTorch on Nov 5"}'
```
Use `http://localhost:8000/analyze` for direct API testing. Escalations persist a local ticket; no external email or real operator integration is configured. The workflow is retrieval-augmented and returns grounded corpus text, not an external generative LLM. The full curriculum corpus was missing; an authored FAQ proxy is supplied. Local database is illustrative; production needs authentication, PII safeguards, an approved corpus, and a larger chronological validation set.

## Repository
- data/ raw CSV, authored FAQ corpus, embeddings
- database/ SQLite schema, queries, Mermaid ERD
- models/ PyTorch state dictionaries and Gensim model
- notebooks/ three executable notebooks and integration notebook
- outputs/ generated charts, SQL exports, metrics and test evidence
- scripts/ modular training, NLP and HTTP service
- n8n_workflows/ importable webhook workflow
- docs/ charter, report, deck and walkthrough

## Verified runtime evidence
The actual n8n 2.0.0 local workflow was imported, published and exercised with ten real HTTP POST requests (five answer and five escalation), using the localhost Python service. Median 54.23 ms and max 77.70 ms. See outputs/n8n_validation.json. The CLI import needed a local workflow version-history repair before publish; for normal use import and publish through the n8n editor. Docker setup was not separately executed.

## Share the repository
Unzip, open a terminal in sprints_capstone, and run:
```sh
git init
git add .
git commit -m "Sprints learner success capstone"
```
Create a new repository in your own GitHub account, use the repository's remote URL, and push. Do not publish actual learner personal data.
