# Claude Code Session Notes

**Date:** October 22, 2025
**Project:** TEE GPU SoK Paper for ICML
**Session Goal:** Design research paper structure and experimental plan

---

## Session Summary

Collaborated with user to design a Systemization of Knowledge (SoK) paper about TEE GPU for AI researchers, targeting ICML 2025.

### Key Decisions Made:

1. **Target Audience:** ICML (AI/ML conference, not security)
2. **Hardware:** H200 GPU available for experiments
3. **Core Focus:** Runtime verifiability of AI models (not just privacy/performance)
4. **Main Application:** Private chat and verifiable LLM inference
5. **Timeline:** ~4 months to ICML deadline (Feb 2025)

---

## Problem Statement Evolution

### Initial Discussion:
- User wanted to write about TEE GPU for AI researchers
- Concerned about showing novelty beyond just summarizing existing work
- Wanted to address AI safety problems (bias, alignment, explainability, decentralized power)

### Key Insight:
User identified that **runtime verifiability** is most important:
> "The users need to know what model they are interacting with"

This became the core thesis of the paper.

---

## Core Thesis (Final)

**"Runtime verifiability is the missing piece in AI safety: users need cryptographic proof of WHAT model they're interacting with, not just trust the provider's claims. TEE GPU makes this practical."**

### Why This Matters:
- Current AI has "verification crisis": no proof you're getting claimed model
- Providers can substitute models, change configs, apply hidden filters
- No forensic evidence when things go wrong
- TEE GPU provides hardware-rooted cryptographic attestation

---

## Novel Contributions

### 1. Framework: Trust Hierarchy for AI
Three levels of verification:
- **Level 0**: No verification (trust provider's claims)
- **Level 1**: Behavioral verification (test model behavior)
- **Level 2**: Cryptographic verification (TEE attestation)

Maps different use cases to required trust level.

### 2. Empirical Validation
Comprehensive benchmarks on H200:
- Private chat overhead
- Model substitution detection
- Configuration integrity
- Audit trail capabilities
- Multi-model characterization

### 3. Research Agenda
Open problems for ML community:
- Efficient approximate verification
- Privacy-utility trade-offs
- Byzantine-robust federated learning
- TEE-assisted interpretability

---

## Experimental Plan

### Must-Have Experiments (Core):
1. **Private Chat Overhead** (Exp 3)
   - End-to-end encrypted inference
   - Measure TTFT, ITL, TPS, QPS
   - Show <7% overhead

2. **Model Substitution Detection** (Exp 1)
   - Test attack scenarios (cost optimization, A/B testing, targeted)
   - Prove 100% detection with attestation
   - ~5ms attestation overhead

3. **Multi-Model Benchmark** (Exp 5)
   - Reproduce Hopper paper on H200
   - Test 8B, 14B, 70B, quantized models
   - Characterize overhead patterns

### Nice-to-Have:
4. **Configuration Integrity** (Exp 2)
   - Detect hidden filtering/bias
   - Verify inference parameters

5. **Audit Trail** (Exp 4)
   - Tamper-evident logging
   - Zero-knowledge auditing

---

## Paper Structure (16-17 pages)

1. **Introduction** (2 pages)
   - Motivate with verification crisis
   - Model Identity Problem

2. **Background** (1.5 pages)
   - TEE GPU primer
   - Threat model

3. **Framework: Trust Hierarchy** (3 pages)
   - Level 0-2 definitions
   - Use case mapping
   - Novel contribution

4. **System Design** (2 pages)
   - Architecture
   - Attestation protocol
   - Privacy guarantees

5. **Empirical Evaluation** (4 pages)
   - 5 experiments
   - H200 results

6. **Discussion** (2 pages)
   - What TEE enables
   - Limitations
   - Open problems

7. **Related Work** (1.5 pages)
   - Private inference (crypto)
   - Verifiable computation
   - Model fingerprinting

8. **Conclusion** (0.5 pages)
   - Call to action

---

## Timeline (4 months to ICML)

### Month 1: Setup + Baseline
- Setup H200 with TEE
- Deploy models
- Reproduce Hopper paper
- Run initial benchmarks

### Month 2: Core Experiments
- Experiment 3: Private chat
- Experiment 1: Model substitution

### Month 3: Extended Experiments + Writing
- Experiment 2: Config integrity
- Experiment 4: Audit (if time)
- Draft Sections 1-5

### Month 4: Polish + Submit
- Complete writing
- Revisions
- Submit

---

## Key Insights from Discussion

### What Makes This Novel?

1. **First comprehensive framework** for AI verification trust levels
2. **First empirical evaluation** of model identity verification with TEE GPU
3. **First to frame TEE GPU** as infrastructure for AI safety (not just performance/privacy)
4. **Addresses real problem**: AI industry verification crisis

### Controversial Stance (Hook):

> "Current AI safety research has a blind spot: it assumes honest execution. Fairness metrics assume you're measuring the **real** model. Alignment techniques assume RLHF was **actually done**. Users have no recourse against powerful AI companies."

> "The AI industry tells users to trust them. We show how to verify them instead."

### What TEE GPU Does NOT Solve:

1. Model correctness (only identity)
2. Training-time verification (focus is inference)
3. Hardware vulnerabilities (side-channels)
4. Trust in hardware manufacturer

Being honest about limitations strengthens the paper.

---

## Related Papers Discussed

### Paper 1: Confidential Computing on NVIDIA Hopper GPUs
- Performance benchmark study (H100)
- Key finding: <7% overhead for typical LLM queries
- Bottleneck is CPU-GPU data transfer (PCIe), not computation
- Larger models have less overhead

### Paper 2: dstack - Zero Trust Framework
- Portable confidential containers
- Decentralized code management (blockchain-controlled)
- Verifiable domain management (ZT-TLS)
- Key insight: Plan for TEE compromise, enable recovery

### Relevance to Our Paper:
- Build on their performance results (reproduce on H200)
- Use their framework concepts (dstack-KMS, attestation)
- Focus on **AI-specific verification problem** (model identity)

---

## Datasets to Use

### For Inference Benchmarks:
- ShareGPT (conversational data)
- LMSYS-Chat (multi-turn)
- Anthropic HH-RLHF

### For Bias Testing:
- BOLD (bias in generation)
- WinoBias (gender bias)
- StereoSet (stereotypical bias)

### For Fingerprinting:
- MMLU (capability benchmark)
- TruthfulQA (behavior characterization)

---

## Open Questions for User

### To Resolve:
1. Dataset preference: ShareGPT vs. LMSYS?
2. Implement prototype UI for verifiable chat?
3. Find collaborators for:
   - Fairness testing (domain expertise)
   - Privacy analysis (formal guarantees)
   - Writing/positioning for ICML

### Technical Details:
1. Attestation granularity: per-query or batched?
2. Key distribution: how do users get verification keys?
3. Multi-GPU: extend to multi-GPU serving?

---

## Action Items

### For User:
- [ ] Review paper-design.md
- [ ] Decide on dataset choices
- [ ] Identify potential collaborators
- [ ] Setup H200 access and TEE environment
- [ ] Start Month 1 tasks (infrastructure setup)

### Next Discussion Topics:
- Detailed experimental protocols
- Attestation protocol design
- Privacy/security formal analysis
- Writing strategy for ICML audience

---

## Key Files Created

1. **paper-design.md**: Complete paper structure, experiments, timeline
2. **claude.md**: This file - session notes and decisions

---

## References for Later

### Must-Read Papers:
- Hopper benchmark paper (2409.03992v4)
- dstack framework (2509.11555v1)
- Model stealing (Tramèr et al., 2016)
- Model fingerprinting (Lukas et al., 2019)

### Background Reading:
- TEE fundamentals (Intel TDX, AMD SEV, NVIDIA H100/H200)
- Private inference (CrypTFlow, Delphi)
- Verifiable computation (zkSNARKs)
- AI governance (Model Cards, EU AI Act)

---

## Session Reflections

### What Went Well:
- Clear focus emerged: runtime verifiability
- Strong thesis developed
- Comprehensive experimental plan
- Honest about limitations

### Key Turning Point:
When user said "verifiability, especially runtime verifiability is most important" - this focused the entire paper around proving model identity, not just privacy or performance.

### Positioning Success:
Framed TEE GPU as **infrastructure for AI safety**, not just a performance optimization. This resonates with ICML audience and addresses real problems.

---

## Quote to Remember

User's insight:
> "I think verifiability, especially runtime verifiability is the most important. The users need to know what model they are interacting with."

This became the core thesis and makes the paper highly relevant for current AI governance discussions.

---

## End of Session
