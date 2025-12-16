---
title: "TEE GPU for AI: Discussion with Security Researcher"
tags: TEE, GPU, AI Security, Research Interview
description: Discussion slides for TEE GPU research paper development
slideOptions:
  transition: slide
  theme: white
---

# TEE GPU for AI
### Research Discussion & Interview

Exploring practical applications and value propositions of confidential AI computing

---

## Quick Context Refresh

**TEE GPU = Trusted Execution Environment for GPUs**

Recent hardware capabilities:
- NVIDIA H100/H200 with confidential computing
- Intel TDX integration
- Hardware-rooted attestation for AI workloads

**Your prior exposure**: dstack framework for zero-trust AI deployment

---

## Today's Goals

**Part 1: Understanding Your Workflow** (15-20 min)
- How you train, fine-tune, and deploy models
- Tools and infrastructure you use
- Pain points in current workflow

**Part 2: Expert Consultation** (20-25 min)
- Value proposition of TEE GPU for AI
- Research direction validation
- Open questions and challenges

---

# Part 1: Developer Workflow Interview

Understanding practical AI development needs

---

## Training & Fine-tuning Workflow

### Questions:

1. **What models do you typically work with?**
   - Sizes (8B, 70B, 400B+)?
   - Architectures (transformers, diffusion, etc.)?
   - Training from scratch vs. fine-tuning?

2. **What's your typical training setup?**
   - Local GPUs, cloud providers, HPC clusters?
   - Single-GPU vs. multi-GPU/distributed training?
   - How do you handle large models (quantization, LoRA, etc.)?

---

## Infrastructure & Tools

3. **What frameworks and tools do you use?**
   - Training: PyTorch, JAX, DeepSpeed, FSDP?
   - Serving: vLLM, TGI, TensorRT-LLM?
   - Orchestration: Kubernetes, Slurm, custom scripts?

4. **Data handling:**
   - How do you manage training datasets?
   - Privacy concerns with data (regulations, IP)?
   - Multi-party collaboration scenarios?

---

## Migration to TEE GPU: Critical Factors

### The Big Question:
**What would it take for you to migrate to TEE GPU?**

Consider these aspects:

| Factor | Current State | TEE GPU Trade-off |
|--------|---------------|-------------------|
| **Performance overhead** | Baseline | +5-10% latency acceptable? |
| **Memory overhead** | Full capacity | Reduced capacity for isolation? |
| **Compatibility** | Native tools | Re-compilation/adaptation needed? |
| **Operational complexity** | Standard ops | New attestation workflow? |

---

## Pain Points & Priorities

5. **What are your biggest concerns when deploying models?**
   - Model IP protection?
   - Data privacy (user queries)?
   - Compliance (HIPAA, GDPR, EU AI Act)?
   - Multi-tenancy isolation?
   - Adversarial attacks?

6. **Ranking exercise:** Priority order (1-5)
   - ☐ Performance (lowest latency)
   - ☐ Cost (cheapest compute)
   - ☐ Privacy (data/model confidentiality)
   - ☐ Verifiability (prove model identity)
   - ☐ Ease of use (minimal workflow changes)

---

## Specific Scenarios

**Scenario 1: Private Fine-tuning**
- You have proprietary dataset
- Need to fine-tune GPT-4 class model
- Can't send data to OpenAI/Anthropic
- **Would TEE GPU help? What's missing?**

**Scenario 2: Model Serving**
- Deploying 70B model to customers
- Customers want proof they're getting the real model
- Need audit trail for compliance
- **Would attestation be useful? How would you use it?**

---

# Part 2: Expert Consultation

Your perspective as an AI security researcher

---

## Core Research Question

### Our Paper Thesis:
> **"Runtime verifiable AI is the missing piece in AI safety: users need cryptographic proof of WHICH model they're interacting with."**

We propose **Trust Hierarchy**:
- **Level 0**: Trust provider (status quo)
- **Level 1**: Behavioral testing (fingerprinting)
- **Level 2**: Cryptographic attestation (TEE GPU)

**Your reaction?**
- Is this framing useful?
- What's missing?
- Alternative perspectives?

---

## Value Proposition: Where's the Gold?

**We've identified several potential values:**

1. **Verifiable AI** (our focus)
   - Prove model identity cryptographically
   - Detect model substitution attacks
   - Audit trail for compliance

2. **Confidential AI**
   - Private inference (encrypt user queries)
   - Model IP protection
   - Multi-party computation

3. **Accountable AI**
   - Tamper-evident logs
   - Forensic evidence
   - Regulatory compliance

**Which resonates most with you? Why?**

---

## Verifiable AI: Use Cases

**Proposed scenarios where verification matters:**

| Domain | Why Verify? | Feasibility? |
|--------|-------------|--------------|
| Healthcare | Liability, FDA approval | High stakes |
| Finance | Regulatory compliance | Audit requirements |
| Legal | Evidence admissibility | Chain of custody |
| Research | Reproducibility | Academic integrity |
| Enterprise | SLA enforcement | Contractual |

**From your experience:**
- Which use cases are real problems?
- What are we missing?
- Where would people actually pay for verification?

---

## Confidential AI: The Privacy Angle

**TEE GPU enables:**
- End-to-end encrypted inference
- Model weights never exposed to cloud provider
- Private multi-party training

**Trade-offs:**
- ~5-10% performance overhead
- Reduced memory capacity
- Operational complexity

### Questions:
1. **Is 5-10% overhead acceptable for privacy?**
   - For what applications?
   - What's the threshold?

2. **Privacy vs. performance vs. cost:**
   - How do you make this trade-off?
   - Real-world examples?

---

## Research Challenges: Your Take

**We identified these open problems:**

1. **Verified Training** (not just inference)
   - Multi-GPU attestation
   - Checkpoint integrity
   - Feasible? Worth solving?

2. **TEE + Differential Privacy**
   - Can we combine guarantees?
   - Formal privacy analysis
   - Practical benefits?

3. **Byzantine-Robust Federated Learning**
   - TEE as aggregator
   - Provably honest aggregation
   - Real-world value?

**Which problems excite you? Which are dead ends?**

---

## The Elephant in the Room: Limitations

**Honest limitations we discuss in paper:**

1. **Hardware trust assumption**
   - Must trust NVIDIA, Intel
   - Hardware bugs (Spectre, Meltdown)
   - Supply chain attacks

2. **Model correctness ≠ Model identity**
   - TEE proves which model ran
   - Doesn't prove model is safe/aligned
   - Backdoors in weights undetected

3. **Side-channel attacks**
   - Timing, power analysis
   - Cache attacks
   - Not fully mitigated

**Are we being too honest? Not honest enough?**

---

## Attack Surface: Security Analysis

### Threat Model:
**We protect against:**
- Malicious cloud provider
- Model substitution attacks
- Configuration tampering
- Inference result manipulation

**We DON'T protect against:**
- Hardware manufacturer backdoors
- Side-channel attacks (timing, power)
- Training-time attacks
- Adversarial inputs

### Critical Question:
**What attacks are we missing?**
**What should we test in evaluation?**

---

## Evaluation Plan: Sanity Check

**Proposed experiments on NVIDIA H200:**

| Exp | Goal | Metric |
|-----|------|--------|
| 1 | Model substitution detection | 100% detection, 5ms overhead |
| 2 | Config integrity | Detect tampering |
| 3 | Private chat overhead | <7% latency increase |
| 4 | Audit trail | 1KB/query, fast verify |
| 5 | Multi-model benchmark | Overhead vs. model size |

**Your feedback:**
- Missing experiments?
- Better baselines to compare?
- Realistic attack scenarios?

---

## Practical Deployment: Reality Check

**For TEE GPU to be adopted, what needs to happen?**

**Technical:**
- [ ] Mature hardware (fewer bugs)
- [ ] Better tooling (easier integration)
- [ ] Performance parity (<2% overhead)
- [ ] Standard APIs

**Ecosystem:**
- [ ] Cloud provider support
- [ ] Framework integration (PyTorch, vLLM)
- [ ] Developer education
- [ ] Clear value proposition

**Policy/Market:**
- [ ] Regulatory drivers (EU AI Act?)
- [ ] Customer demand for verification
- [ ] Pricing models for attestation
- [ ] Industry standards

**What's the biggest blocker from your perspective?**

---

## Alternative Approaches: Why Not...?

**We compare TEE GPU with:**

1. **Homomorphic Encryption**
   - 100-1000x slower
   - No trust assumptions
   - When to use instead?

2. **Zero-Knowledge Proofs**
   - Publicly verifiable
   - 10000x slower proof generation
   - Complementary or competitive?

3. **Trusted Third Party**
   - Simpler architecture
   - Single point of failure
   - Still viable?

4. **Behavioral Testing**
   - No hardware dependency
   - Statistical guarantees only
   - Good enough for most cases?

**What's the right comparison? Are we fair?**

---

## Controversial Take: Trust Axioms

**We argue current AI has "blind trust" problem:**
- Users trust provider claims (model cards)
- No cryptographic guarantees
- Plausible deniability when things go wrong

**TEE GPU shifts burden of proof:**
- From "trust us" to "verify yourself"
- Hardware-enforced accountability
- Immutable audit trails

### Devil's Advocate:
**"Do users actually care about verification?"**
**"Is this solving a problem that doesn't exist?"**

**Your honest opinion?**

---

## Research Positioning: ICML vs. Security Venue

**Our dilemma:**

**If we position as:**
- **ML/AI Conference (ICML)**: Need to emphasize ML contributions
  - Framework for trust in AI
  - Evaluation on modern workloads
  - Research agenda for community

- **Security Conference (S&P, CCS)**: Need to emphasize security
  - Threat models
  - Attack scenarios
  - Formal guarantees

**Which positioning is stronger?**
**What makes this compelling to each audience?**

---

## Novel Contributions: What's Actually New?

**We claim:**

1. **First** comprehensive TEE GPU evaluation for LLMs
2. **First** trust hierarchy framework for AI verification
3. **First** to position TEE as AI safety infrastructure (not just privacy)
4. **First** practical system <10% overhead for verifiable inference

**Sanity check:**
- Are these claims defensible?
- What's the killer contribution?
- What are we overclaiming?

---

## Connections to Recent Work

**Related recent papers:**

1. **GPU Travelling (CCS'25)**: TEE GPU for collaborative training
   - Eliminates data transmission
   - 4x speedup for dataset loading
   - **How does this relate to our work?**

2. **CipherSteal (S&P'25)**: Side-channel attacks on TEE-shielded models
   - Steal input data from ciphertext
   - **Should we discuss as limitation?**

3. **zkML → zkLLM → zkLoRA**: Zero-knowledge ML
   - Different trust model
   - **Complementary or competitive?**

**Your take on positioning vs. these works?**

---

## Open Questions for Discussion

**High-priority questions:**

1. **Value proposition:** Verifiable AI vs. Confidential AI - which matters more?

2. **Adoption barriers:** What's the #1 blocker for real-world deployment?

3. **Evaluation gaps:** What experiments would convince YOU this is useful?

4. **Research direction:** Should we focus on inference or training?

5. **Threat model:** What attacks are we underestimating?

6. **User experience:** How to make attestation usable for non-experts?

---

## Brainstorming: What Could TEE GPU Enable?

**Wild ideas / future applications:**

- **Verifiable AI marketplaces**: Cryptographically prove model quality
- **Privacy-preserving model debugging**: Debug without seeing data
- **Accountable recommendation systems**: Prove no discrimination
- **Cross-border AI compliance**: Satisfy multiple jurisdictions
- **Secure model auctions**: Bid on models without exposing them
- **Byzantine-robust federated learning**: Malicious client detection

**What resonates? What's science fiction?**
**Other applications we should explore?**

---

## Action Items: Next Steps

Based on our discussion:

**From developer interview:**
- [ ] Incorporate workflow insights into design
- [ ] Prioritize features based on pain points
- [ ] Adjust evaluation based on realistic scenarios

**From expert consultation:**
- [ ] Refine value proposition
- [ ] Strengthen threat model
- [ ] Address identified gaps in evaluation
- [ ] Position paper based on feedback

**Follow-up:**
- Share draft paper for detailed feedback
- Collaborate on specific experiments?
- Co-author or acknowledgment?

---

## Thank You!

### Contact & Collaboration
- **Paper draft**: Available for review
- **Code/Experiments**: Will be open-sourced
- **Collaboration**: Open to research partnerships

### Let's Continue the Discussion
- **Questions for me?**
- **Areas to dive deeper?**
- **Collaborative opportunities?**

---

# Appendix: Technical Deep Dives

(Backup slides for detailed technical discussions)

---

## Attestation Protocol Details

**What's included in attestation report:**

```json
{
  "model_hash": "SHA256(weights)",
  "code_hash": "SHA256(inference_code)",
  "config": {
    "temperature": 0.7,
    "top_p": 0.9,
    "safety_filter": "enabled",
    "system_prompt": "hash"
  },
  "query_hash": "SHA256(user_query)",
  "response_hash": "SHA256(output)",
  "timestamp": 1234567890,
  "nonce": "random_challenge",
  "signature": "TEE_private_key_sign(...)"
}
```

**Verification steps:**
1. Check signature against TEE certificate chain
2. Verify hashes match expected values
3. Ensure timestamp is recent (replay protection)
4. Check nonce matches challenge (freshness)

---

## Performance Breakdown

**Where does overhead come from?**

| Component | Overhead | Mitigation |
|-----------|----------|------------|
| Memory encryption | ~2-3% | Hardware acceleration |
| PCIe transfer | ~3-5% | Bottleneck, hardware-limited |
| Attestation generation | ~0.5% | Amortize across batch |
| Context switching | ~1% | Keep long-running TEE |

**Total: ~5-10% for typical workloads**

**Key insight:** Overhead decreases with model size
- Larger models → more compute per transfer
- 70B models → <2% overhead
- Compute-bound (good) vs. memory-bound (bad)

---

## Multi-GPU Challenges

**Extending to distributed training/serving:**

**Challenge 1: Cross-GPU communication**
- Need encrypted interconnect (NVLink/PCIe)
- Attestation for each GPU
- Collective verification

**Challenge 2: Checkpoint integrity**
- Distributed checkpointing
- Atomic snapshots
- Rollback on failure

**Challenge 3: Scalability**
- Attestation overhead × num_gpus?
- Aggregated attestation?
- Merkle tree of GPU states?

**Status:** Open research problem
**Our scope:** Single-GPU inference (tractable for paper)

---

## Comparison: TEE vs. Crypto

**Why not just use Homomorphic Encryption?**

| Approach | Performance | Trust Model | Public Verify |
|----------|-------------|-------------|---------------|
| **HE** | 100-1000× slow | No hardware trust | ❌ No |
| **MPC** | 50-200× slow | Multi-party | ❌ No |
| **ZK-SNARK** | 10000× slow (prove) | No hardware trust | ✅ Yes |
| **TEE** | 1.05-1.1× baseline | Trust hardware | ⚠️ With cert chain |

**Trade-off space:**
- **Performance critical** → TEE
- **No hardware trust** → Crypto
- **Public verifiability** → ZK
- **Multi-party** → MPC

**Our positioning:** TEE is practical for real-time LLM inference where crypto is prohibitively slow

---

## Failure Modes & Mitigations

**What can go wrong?**

| Failure | Impact | Detection | Recovery |
|---------|--------|-----------|----------|
| TEE crash | Inference fails | Timeout | Restart, redundancy |
| Hardware bug | Security breach | Vendor patch | Key rotation |
| Side-channel | Info leak | Monitoring | Noise injection |
| Rollback attack | Stale attestation | Timestamp | Nonce verification |
| Model corruption | Wrong results | Checksum | Reload from storage |

**Defense-in-depth:**
- Multiple TEEs (Byzantine consensus)
- Rapid key rotation
- Continuous monitoring
- Gradual rollout

---

## Cost Analysis

**What's the TCO for TEE GPU?**

**Hardware premium:**
- H200 with TEE: +10-15% cost vs. non-TEE H100
- Amortized over 3-year lifetime

**Operational costs:**
- Attestation storage: ~1KB/query = <$10/year for 1M daily queries
- Verification compute: negligible (client-side)
- Audit infrastructure: ~$100/month for compliance-grade storage

**Break-even analysis:**
- **If data breach costs > $X**: TEE is worth it
- **If compliance fine risk > $Y**: TEE is worth it
- **If customer churn from mistrust > $Z**: TEE is worth it

**Question:** How to quantify value of trust?

---

## Integration Example: vLLM

**How to integrate with existing serving frameworks:**

```python
# Standard vLLM
from vllm import LLM
llm = LLM(model="meta-llama/Llama-3.1-70B")
output = llm.generate("Hello, world!")

# vLLM with TEE attestation
from vllm_tee import SecureLLM
llm = SecureLLM(
    model="meta-llama/Llama-3.1-70B",
    tee_mode=True,
    attestation_enabled=True
)
output, attestation = llm.generate(
    "Hello, world!",
    include_attestation=True
)

# Verify attestation client-side
from tee_verify import verify_attestation
assert verify_attestation(
    attestation,
    expected_model_hash=MODEL_HASH,
    expected_config={...}
)
```

**Goal:** Minimal code changes, drop-in replacement

---

## Research Roadmap: 5-Year Vision

**If this paper succeeds, what's next?**

**Year 1-2: Solidify Inference**
- Production-grade implementations
- Multi-GPU serving
- Framework integration (PyTorch, JAX)

**Year 2-3: Expand to Training**
- Distributed training attestation
- Checkpoint integrity
- DP + TEE integration

**Year 3-4: Advanced Applications**
- Federated learning with TEE aggregator
- Privacy-preserving model debugging
- Verifiable fine-tuning

**Year 4-5: Ecosystem & Standards**
- Open attestation standards
- Cross-vendor compatibility
- Policy integration (EU AI Act compliance)

**Your vision? Alternative paths?**

---

## Call to Action

**How you can contribute:**

1. **Experimental validation:**
   - Test on your workloads
   - Report bugs/limitations
   - Suggest realistic benchmarks

2. **Theoretical foundations:**
   - Formal privacy analysis
   - Security proofs
   - Economic modeling

3. **Ecosystem building:**
   - Tool development
   - Framework integration
   - Developer education

4. **Policy engagement:**
   - Regulatory compliance
   - Industry standards
   - Ethics guidelines

**Interested in collaborating?**
