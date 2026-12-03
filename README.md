<div align="center">
  <h1>Ruttansh Bhatelia</h1>
  <p><strong>AI Engineer</strong> · Curious by default. Rigorous in practice.</p>
  <p>
    <a href="https://www.0xrutts.com/" title="Website"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/website-dark-1e8d0855.svg"><img src="assets/readme/website-light-2a1d4257.svg" alt="Website" width="28" height="28"></picture></a>
    &nbsp;&nbsp;&nbsp;
    <a href="https://www.linkedin.com/in/ruttansh" title="LinkedIn"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/linkedin-dark-9a6ef6e1.svg"><img src="assets/readme/linkedin-light-ed1ba4c6.svg" alt="LinkedIn" width="28" height="28"></picture></a>
    &nbsp;&nbsp;&nbsp;
    <a href="mailto:rutts291@gmail.com" title="Email"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/email-dark-060b84ad.svg"><img src="assets/readme/email-light-1f9cd172.svg" alt="Email" width="28" height="28"></picture></a>
  </p>
</div>

I'm an AI engineer who needs to know why things are the way they are. I work on making AI systems trustworthy enough to leave alone. In practice that's coding agents that run unattended and stay sandboxed, honest and on what the person asked for. More and more I'm drawn to the research side of the same question, AI safety: whether a model can be trusted, and how we'd know.

## Selected work

### [Keeping Agents Honest (kah)](https://github.com/rutts29/keeping-agents-honest)

A supervisor for unmodified Claude Code and Codex. [Case study](https://claude.ai/artifact/FH7Z6LcgcEcdKGEY9S689h#overview)

- Keeps the developer's exact words and later corrections in an intent history, so instructions survive context compaction.
- Checks every commit against that intent and steers the agent back through its native hooks, quoting the developer's own words.
- In a 31-commit replay, kah's commit screen escalated 7 of 8 planted violations with 0 of 23 normal commits flagged. On real work (safetensors #878), kah caught three defects in Codex's commits, each fixed in the next commit.
- Runs third-party repo commands in gVisor on a commodity VPS where KVM microVMs can't run: read-only root, all capabilities dropped, network off by default, model logins kept on the host.
- Runs unattended tasks in their own Git worktrees and tests each agent commit from a fresh checkout. Each run lands as a branch with a report, and merging, pushing and deploying stay a human decision by design.

`Rust` · `gVisor` · `Claude Code` · `Codex`

### [Torq Code](https://github.com/rutts29/torqcode)

A coordination layer that lets several coding agents work on one git repository at once.

- Gives each agent a lease on the files it means to change. Leases are shared by default, so two agents can work in one file, and a real conflict goes back to the agent whose change caused it, before anything lands.
- Lands every change through one verified lane: each change is rebased, tested in a sandboxed container with no network, and trunk moves only to the exact commit that was verified. A change that touches files outside its lease is refused.
- Records every decision in an append-only SQLite event log that state is rebuilt from, so the daemon recovers from a `kill -9`, even mid-landing. Agents use it through ten MCP tools, and a read-only web console shows who is in which files and what each landing decided.
- Measured against a merge queue on 21 tasks from real issues and security advisories in pydantic-ai, agno and fastmcp, with the rules fixed before the run: same cost and time, hidden tests passed in 60 of 63 runs versus the queue's 57, and no run broke trunk.

`Go` · `Python` · `SQLite` · `Docker` · `MCP`

### More

- [agentlog](https://github.com/rutts29/agentlog): local-first observability for coding agents. It normalizes sessions from seven coding tools into a provenance-tracked SQLite ledger, served through a CLI, a dashboard and read-only MCP tools.

## Experience

- **AI Engineer & ML Researcher, [CredShields](https://credshields.com/)** · Apr 2025 – Sep 2026 · Remote
  - Owned the AI layer of [SolidityScan](https://solidityscan.com/) that cuts the false positives customers see: an LLM re-checks each finding against similar real audit findings (RAG). Extended it from 2–3 vulnerability categories to all of them.
  - Built the production foundation of [CredShields One](https://one.credshields.com/), an AI penetration-testing platform where an orchestrator agent splits each test across sub-agents that run scans in sandboxes.
  - Built OpenHands agents over the Agent Communication Protocol (ACP) that the engineering team called from Slack to debug problems, create issues and open PRs.
  - Fine-tuned and published Solidity-CodeGen-v0.1 (Qwen3-4B) with LoRA, served with vLLM in an OpenZeppelin MCP workflow.
- **[Sheridan Centre for Applied AI](https://www.sheridancollege.ca/research/centres/applied-ai)** · May 2024 – Apr 2025 · Applied research with industry partners
  - ML Researcher with [TELUS](https://www.telus.com/) · Jan – Apr 2025: VAE and DDPM models that synthesize RSSI fingerprints for indoor localization.
  - Full Stack Developer with [McMaster University](https://www.mcmaster.ca/) · Sep – Dec 2024: a cross-platform Flutter client for a research app handling sensitive health data.
  - ML Researcher with [Osteoporosis Canada](https://osteoporosis.ca/) · May – Aug 2024: fracture-risk prediction with a soft-voting ensemble.

## Research

**[Low-Error Indoor Positioning via Synthetic RSSI Augmentation and Zx–WKNN Hybrid Model](https://doi.org/10.1109/MSWiM67937.2025.11309178)** · IEEE MSWiM 2025 · [DBLP](https://dblp.org/rec/conf/mswim/AhmedSCDZB25)

Honours BSc in Computer Science, Sheridan College. Thesis on smart-contract vulnerability detection with CodeBERT and graph models.

Open to applied AI, agent infrastructure, forward-deployed and research roles.
