# 🧠 SmartHelp: The Hallucination-Proof HR Bot

**An Advanced RAG Pipeline using Query Expansion and Cross-Encoder Reranking.**

## 📖 Overview
Standard RAG (Retrieval-Augmented Generation) systems often fail because they rely on simple keyword matching. If a user asks a vague question, the system retrieves irrelevant documents, leading to "hallucinations" (wrong answers).

**SmartHelp** solves this by implementing a two-stage optimization pipeline:
1.  **Pre-Retrieval:** It rewrites user queries to ensure the vector database understands the *intent*, not just the keywords.
2.  **Post-Retrieval:** It uses a Cross-Encoder (FlashRank) to "grade" the retrieved documents and discard irrelevant ones before they reach the LLM.

## 🚀 The Business Problem
**Scenario:** An HR Policy Database.
* **Policy A:** "Lunch breaks are 1 hour and **unpaid**."
* **Policy B:** "Client **lunch** expenses are reimbursed up to $50."

**The Failure:** If a user asks *"Can I expense lunch?"*, a standard vector search might return Policy A because it matches the word "lunch." The AI then incorrectly answers: *"No, lunch is unpaid."*

**The Solution:** SmartHelp expands the query to *"What is the reimbursement policy for meals?"* and then reranks the results to ensure Policy B (Expense Policy) ranks higher than Policy A (Time Policy).

---

## 🛠️ Tech Stack

* **Python 3.12**
* **Package Manager:** `uv` (for ultra-fast environment management)
* **Orchestration:** LangChain v0.3
* **Vector Database:** ChromaDB (Local, in-memory)
* **LLM:** OpenAI GPT-3.5/4o
* **Reranker:** FlashRank (Local, CPU-optimized Cross-Encoder)

---

## ⚙️ Architecture

```mermaid
graph LR
    A[User Query] --> B[Pre-Retrieval: MultiQuery]
    B --> C{Generate 3 Variations}
    C --> D[Vector Store Search]
    D --> E[Raw Retrieved Docs]
    E --> F[Post-Retrieval: FlashRank]
    F --> G{Filter & Re-Order}
    G --> H[LLM Generation]
    H --> I[Final Accurate Answer]
```

### 1. Pre-Retrieval (Query Expansion)
We use `MultiQueryRetriever`. It uses an LLM to generate multiple perspectives of the user's question.
* *Input:* "lunch money"
* *Generated:* "What is the meal reimbursement limit?", "Is lunch an allowable expense?", "Per diem rules for food."

### 2. Post-Retrieval (Reranking)
We use `FlashrankRerank`. It acts as a judge. It takes the documents found by the vector search and scores them based on true relevance to the query, discarding "noise."

---

## 💻 Installation & Setup

This project uses **uv** for dependency management.

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/yourusername/smarthelp-rag.git](https://github.com/yourusername/smarthelp-rag.git)
    cd smarthelp-rag
    ```

2.  **Install Dependencies:**
    ```bash
    # This installs specific pinned versions for stability
    python -m uv sync
    ```

3.  **Environment Setup:**
    Create a `.env` file in the root directory:
    ```ini
    OPENAI_API_KEY=sk-your-key-here
    # Optional: For detailed debugging
    LANGCHAIN_TRACING_V2=true
    LANGCHAIN_API_KEY=ls-your-langsmith-key
    ```

4.  **Run the Project:**
    Open the notebook `notebooks/rag_pipeline.ipynb` in VS Code.
    *Ensure your kernel is set to `.venv (Python 3.12)`.*

---

## 🧪 Example Usage

**The "Impossible" Query:**
```python
query = "Can I expense lunch?"
```

**Step 1: Naive Retrieval (Hidden)**
* *Result:* Finds "Policy A: Lunch breaks are unpaid."
* *Score:* High (due to keyword "lunch").

**Step 2: SmartHelp Pipeline**
* *Expanded Query:* "What are the rules for client meal reimbursement?"
* *Reranked Result:* "Policy B" is promoted to the top. "Policy A" is demoted/removed.
* *Final Answer:* "Yes, you can expense client lunches up to $50."

---

## 📂 Project Structure

```text
.
├── .venv/                  # Virtual environment (managed by uv)
├── notebooks/
│   └── rag_pipeline.ipynb  # The interactive step-by-step logic
├── .env                    # API Keys (GitIgnored)
├── .gitignore              # Standard Python gitignore
├── pyproject.toml          # Dependency configuration
└── README.md               # This file
```

## 🔮 Future Improvements
* Add a **Streamlit** UI for file upload.
* Implement **Parent-Document Retrieval** for handling large PDF manuals.
* Switch to a local LLM (like Llama 3) for full data privacy.