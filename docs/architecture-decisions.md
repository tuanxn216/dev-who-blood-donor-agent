# Architecture Decisions

## 1. Low-code conversational agent (not coded)
**Decided:** Build `DonorGuideAgent` as a UiPath low-code conversational agent.
**Options:** low-code (configure via `agent.json` + pre-built tools) vs. coded (Python: LangGraph / LlamaIndex / OpenAI Agents).
**Why:** For multi-turn chat use cases, low-code conversational agents are the recommended production path. No custom orchestration is needed for grounded Q&A.

## 2. Q&A only for v1
**Decided:** v1 answers questions and nothing more.
**Why:** The originating customer scope (Epic go-live L0 agent) explicitly de-scoped ticket creation and multi-agent orchestration for the first demo. Keep the surface small and demoable within ~a month. ServiceNow help-desk triage is phase two.

## 3. Role-awareness in the prompt, not the input schema
**Decided:** The agent adapts depth/language for donor vs. nurse vs. clinician via system-prompt instructions, inferring or asking for role. No `userRole` field in `inputSchema`.
**Options:** prompt-only behavioral role-awareness vs. a passed-in `userRole` attribute from the chat surface.
**Why:** Conversational agents should not add input-schema fields unless genuinely needed, and the demo chat surface does not pass SSO role context yet. Promote to a passed-in attribute later if SSO-driven role context is wired.

## 4. Semantic retrieval (not DeepRAG)
**Decided:** The context resource uses `retrievalMode: semantic`, `resultCount: 5`.
**Options:** semantic (fast chunk retrieval) vs. deeprag (inline citations, heavier per turn).
**Why:** A multi-turn chatbot needs low latency. The agent cites sources via the prompt instead. Revisit if leadership prioritizes baked-in provenance over speed.

## 5. Three-document curated corpus
**Decided:** Index donor selection (2012), donor counselling (2014), and phlebotomy best practices (2010).
**Why:** Together they cover the donor journey end to end — eligibility, the counselling/consent conversation, and the draw procedure — so the agent fields a realistic mix of staff and donor questions instead of only eligibility ones. Kept small and high-signal for a demo.

## 6. Grounded-only answers with health-safety guardrails
**Decided:** The system prompt forbids outside knowledge for clinical/procedural content, requires declining out-of-scope questions, bars individual medical advice and eligibility decisions, and includes emergency-redirect language.
**Why:** It is health information. Hallucination or individualized advice is the main risk for this domain.
