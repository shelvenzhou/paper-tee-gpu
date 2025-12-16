# TEE GPU SoK Paper Design

**Target Conference:** ICML 2025
**Timeline:** ~4 months to deadline (February 2025)
**Hardware:** NVIDIA H200 available for experiments

---

## Core Thesis

**"Runtime verifiability is the missing piece in AI safety: users need cryptographic proof of WHAT model they're interacting with, not just trust the provider's claims. TEE GPU makes this practical."**

### Why This Matters

Current AI systems have a **verification crisis**:
- Users can't verify they're getting the claimed model (GPT-4 vs cheaper alternatives)
- No proof that alignment/safety procedures were actually applied
- Providers can silently switch models or apply hidden filters
- "AI washing" - exaggerated claims with no accountability
- When things go wrong, no forensic evidence

**TEE GPU Solution:** Hardware-rooted cryptographic attestation that proves:
1. **Model Identity**: Which model is actually running
2. **Inference Correctness**: Outputs really came from that model
3. **Configuration Integrity**: Runtime parameters (temperature, safety filters)
4. **Privacy**: All verification without leaking user queries

---

## Title Options

1. "Runtime Verifiable AI: Cryptographic Proof of Model Identity and Inference Correctness"
2. "Who Are You Really Talking To? Runtime Verification for Large Language Models"
3. "Hardware-Assisted AI Governance: Opportunities and Challenges"
4. "Beyond Performance: TEE GPU as Infrastructure for Responsible AI"

---

## Paper Structure (16-17 pages)

### 1. Introduction (2 pages)

**Opening Hook:**
> "When you chat with ChatGPT, how do you know it's actually GPT-4? You don't. You trust OpenAI's claim. But what if they:
> - Switched to a cheaper model to save costs?
> - A/B test different models without disclosure?
> - Apply different safety filters based on user demographics?
> - Serve a backdoored model to specific users?
>
> **This is the Model Identity Problem: users have no cryptographic proof of what model they're interacting with.**"

**Content:**
- Motivating examples: GPT-4 degradation, hidden A/B testing, bias incidents
- Problem statement: The Model Identity Problem
- Why current approaches fail:
  - Model cards: Self-reported, no enforcement
  - API documentation: Can be outdated or false
  - Behavioral testing: Expensive, indirect, incomplete
  - Audits: Periodic, not real-time, require trust
- Preview: TEE GPU enables Level 2 verification (cryptographic)
- Contributions summary

---

### 2. Background (1.5 pages)

**TEE Primer:**
- Trusted Execution Environment basics
- Key capabilities: attestation, isolated execution, sealed storage
- Remote attestation: hardware-rooted proof of code identity

**GPU Confidential Computing:**
- NVIDIA H100/H200 Hopper architecture
- TEE mode for GPUs (vs CPU-only TEEs)
- Performance characteristics from prior work

**Threat Model:**
- **What we protect against:**
  - Malicious cloud provider
  - Model substitution attacks
  - Configuration tampering
  - Privacy breaches
- **What we don't protect against:**
  - Hardware vulnerabilities (side-channels)
  - Model correctness (only identity)
  - Training data poisoning

---

### 3. Framework: Trust Hierarchy for AI (3 pages)

**Core Contribution:** Define three levels of verification for AI systems

#### Level 0: No Verification (Status Quo)
- User trusts provider's claims
- No cryptographic guarantees
- **Examples:** ChatGPT, Claude, Gemini

**Trust Assumptions:**
- Provider honestly reports model identity
- Provider doesn't tamper with responses
- Provider applies claimed safety measures

**Risks:**
- Model substitution
- Hidden bias/filtering
- Plausible deniability for harmful outputs

#### Level 1: Behavioral Verification
- User tests model behavior to infer identity
- Indirect, statistical guarantees

**Approaches:**
- Fingerprinting: Send known prompts, check responses
- Capability testing: Measure performance on benchmarks
- Consistency checks: Same query → same response?

**Limitations:**
- Expensive (many queries needed)
- Incomplete (can't verify every aspect)
- Gameable (adversary can mimic behavior)
- No real-time guarantees

#### Level 2: Cryptographic Verification (TEE GPU)
- Hardware-rooted attestation
- Direct, cryptographic guarantees

**Capabilities:**
- **Model identity**: Hash of weights
- **Code integrity**: Hash of inference implementation
- **Configuration**: Runtime parameters
- **Inference correctness**: Output binding to model

**Advantages:**
- Real-time verification
- Cryptographically unforgeable
- Complete coverage (all aspects)
- Privacy-preserving

**Limitations:**
- Requires trusted hardware (TEE)
- Doesn't verify model quality/correctness (only identity)
- Hardware vulnerabilities possible

#### Use Case Mapping

| Use Case | Trust Level Needed | Why |
|----------|-------------------|-----|
| Casual chat | Level 0 | Low stakes, convenience > verification |
| Healthcare diagnosis | Level 2 | High stakes, need proof for liability |
| Financial advice | Level 2 | Regulatory compliance requires audit trail |
| Content moderation | Level 1-2 | Transparency needed, but scale matters |
| Research experiments | Level 1 | Reproducibility requires verification |
| Legal discovery | Level 2 | Court evidence requires cryptographic proof |

**Novel Insight:**
> Different applications have different verification needs. TEE GPU enables the highest level of trust when needed, but not all applications require it (cost/complexity trade-off).

---

### 4. System Design (2 pages)

#### Architecture Overview

```
User Client
    ↓ (encrypted query)
TEE Gateway (Attestation Layer)
    ↓ (verified request)
Model Server in TEE (H200)
    ↓ (inference)
Response + Attestation Report
```

#### Attestation Protocol

**What's included in attestation:**
```
Attestation Report = Sign_TEE({
    model_hash: SHA256(weights),
    code_hash: SHA256(inference_code),
    config: {temperature, top_p, safety_filters, ...},
    query_hash: SHA256(user_query),
    response_hash: SHA256(model_output),
    timestamp: ...,
    hardware_identity: TEE_cert
})
```

**Verification flow:**
1. **Pre-inference**: User requests attestation for model identity
2. **Inference**: TEE processes query in isolated environment
3. **Post-inference**: Attestation report includes query/response binding
4. **Verification**: User verifies signature and checks hashes

#### Privacy Guarantees

- **Query confidentiality**: Encrypted client → TEE, never exposed to host
- **Response privacy**: Only user can decrypt responses
- **Selective disclosure**: Attestation reveals hashes, not content
- **Audit privacy**: Third-party auditors see commitments, not data

#### Audit Trail Design

**Tamper-evident logging:**
```
Audit Log Entry = {
    attestation_report: {...},
    query_commitment: Hash(query),  // hide content
    response_commitment: Hash(response),  // hide content
    metadata: {timestamp, user_id_hash, ...},
    merkle_proof: {...}  // for efficient verification
}
```

**Properties:**
- Append-only log (cannot modify past entries)
- Merkle tree structure (O(log N) verification)
- Zero-knowledge auditing (learn nothing about content)
- Regulatory compliance (immutable evidence)

---

### 5. Empirical Evaluation (4 pages)

#### Experiment 1: Model Identity Verification

**Research Question:** Can users reliably detect model substitution attacks?

**Setup:**
- Deploy multiple models in TEE: Llama-3.1-8B, Llama-3.1-70B, Phi-3-14B
- **Attack scenarios:**
  1. **Cost optimization attack**: Provider claims 70B but serves 8B
  2. **A/B testing attack**: Silently switch models between users
  3. **Targeted attack**: Serve backdoored model to specific user

**Evaluation:**
- **Baseline (no TEE)**: Users cannot detect substitution
- **With TEE attestation**: Users get cryptographic proof
- **Metrics:**
  - Attestation generation time (overhead)
  - Verification time (user-side)
  - False positive/negative rates
  - Detection accuracy for each attack scenario

**Expected Results:**
- ~5ms overhead for attestation generation
- <1ms verification time on client
- 0% false positives (cryptographically secure)
- 100% detection rate for all substitution attacks

**Why it matters:** **First system to provide runtime verifiable model identity**

---

#### Experiment 2: Configuration Integrity

**Research Question:** Can users verify inference configuration (temperature, safety filters)?

**Setup:**
- Same model (Llama-3.1-70B), different configurations:
  - **Config A**: temperature=0.7, no safety filter
  - **Config B**: temperature=0.0, strict safety filter
  - **Config C**: temperature=0.7, demographic-based filtering (discriminatory)

**Attack scenario:** Provider claims Config A but secretly uses Config C

**Evaluation:**
- Include full configuration in attestation report
- User verifies config matches claimed settings
- **Metrics:**
  - Can users detect configuration mismatches?
  - Overhead of including config in attestation
  - Completeness: what config parameters can be verified?

**Expected Results:**
- Negligible overhead (<1ms)
- 100% detection rate for config tampering
- Complete coverage of inference parameters

**Why it matters:** **Prevents hidden bias in model serving** (e.g., different outputs for different demographics, secret content filtering)

---

#### Experiment 3: Private Conversational AI

**Research Question:** What's the overhead of end-to-end encrypted chat with verifiable inference?

**Setup:**
- **Baseline**: Standard LLM API (HTTPS, no TEE)
- **TEE System**:
  - Client encrypts query → TEE decrypts → inference → encrypt response
  - Attestation report included in every response

**Workload:**
- Conversational AI (multi-turn chat)
- Dataset: ShareGPT or LMSYS-Chat
- Sequence lengths:
  - Short: 100 tokens
  - Medium: 500 tokens
  - Long: 2000 tokens
- Batch sizes: 1, 4, 16

**Metrics:**
- **Latency**:
  - Time-to-First-Token (TTFT)
  - Inter-Token-Latency (ITL)
- **Throughput**:
  - Tokens-per-Second (TPS)
  - Queries-per-Second (QPS)
- **Overhead**: TEE vs. non-TEE baseline

**Expected Results** (based on Hopper paper findings):
- <7% overhead for typical queries (medium length)
- ~2-3% overhead for long sequences
- ~0% overhead for very large models (70B+)
- Privacy + verifiability with minimal performance cost

**Why it matters:** **Proves practical deployment is feasible** - performance is not a barrier to adoption

---

#### Experiment 4: Audit Trail and Forensics

**Research Question:** Can we build verifiable audit trails for AI interactions?

**Setup:**
- Log all interactions with attestations
- Store in tamper-evident log (Merkle tree structure)
- Enable third-party audits without revealing query content

**Use Cases:**
- **Regulatory compliance**: Prove model behavior over time
- **Incident investigation**: "Was this harmful output really from our model?"
- **A/B test transparency**: Disclose which users got which models
- **Forensics**: Post-incident analysis with cryptographic evidence

**Evaluation:**
- **Storage overhead**: Attestation size per interaction
- **Audit time**: Verify N interactions
- **Privacy leakage**: What can auditor learn from log?
- **Completeness**: Can we reconstruct incident from log?

**Metrics:**
- Bytes per interaction
- Verification time: O(1) single entry, O(log N) with Merkle proof
- Information leakage (formal analysis)

**Expected Results:**
- ~1KB per interaction (attestation size)
- O(log N) audit time with Merkle proofs
- Zero-knowledge: auditor learns nothing about query/response content
- Complete forensic trail for compliance

**Why it matters:** **Enables accountable AI without sacrificing privacy** - solves the transparency/privacy dilemma

---

#### Experiment 5: Multi-Model Benchmark

**Research Question:** How does TEE overhead vary across model sizes and architectures?

**Setup - Models on H200:**
- **Small (8B)**: Llama-3.1-8B, Phi-3-mini
- **Medium (14B)**: Phi-3-14B
- **Large (70B)**: Llama-3.1-70B
- **Quantized**: Llama-3.1-70B-4bit (practical deployment)

**Workload Variations:**
- Sequence lengths: 100, 500, 1000, 2000 tokens
- Batch sizes: 1, 4, 16, dynamic (vLLM optimized)
- Input/output ratios: prefill-heavy vs decode-heavy

**Metrics:**
- **Throughput**: TPS, QPS
- **Latency**: TTFT, ITL
- **Overhead breakdown**:
  - Data transfer (CPU-GPU PCIe)
  - Encryption/decryption
  - Attestation generation
  - GPU computation

**Goals:**
- **Reproduce** Hopper paper (H100) results on H200
- **Extend** with more models and architectural diversity
- **Characterize** quantized models (not in prior work)
- **Identify patterns**: When is overhead negligible?

**Expected Results:**
- Consistent with Hopper findings:
  - Overhead decreases with model size
  - Overhead decreases with sequence length
  - Bottleneck is PCIe data transfer, not computation
- New insights:
  - H200 characteristics (higher bandwidth)
  - Quantized model overhead profile

**Why it matters:** **Comprehensive characterization** that future work can reference - establishes baseline for TEE GPU performance

---

### 6. Discussion (2 pages)

#### What TEE GPU Enables (Novel Capabilities)

**1. Runtime Verifiable AI**
- First practical system for cryptographic model identity verification
- Real-time attestation without expensive cryptographic protocols
- Enables user agency: verify before trusting

**2. Privacy-Preserving Verification**
- Solve the transparency/privacy dilemma
- Users can verify without revealing queries
- Auditors can verify without accessing data

**3. Accountable AI Infrastructure**
- Immutable audit trails for compliance
- Forensic evidence for incident investigation
- Shift from "trust us" to "verify yourself"

**4. Decentralized AI Governance**
- No single trusted party needed
- Hardware enforces policies (not humans)
- Enables new business models (verifiable AI marketplaces)

#### Mapping to AI Safety Goals

| AI Safety Problem | How TEE GPU Helps | Limitation |
|-------------------|-------------------|------------|
| **Bias & Fairness** | Verify no hidden demographic-based filtering | Doesn't detect bias in model weights |
| **Value Alignment** | Prove alignment procedures were applied | Doesn't verify alignment quality |
| **Explainability** | Privacy-preserving explanation computation | Doesn't make model inherently interpretable |
| **Decentralized Power** | No central trusted authority | Still requires hardware manufacturer trust |
| **Model IP Protection** | Serve models without exposing weights | Vulnerable to inference attacks |
| **Data Sovereignty** | User data never leaves TEE unencrypted | Doesn't prevent TEE hardware attacks |

**Key Insight:** TEE GPU is a **building block**, not a complete solution. It provides infrastructure-level guarantees that enable, but don't replace, algorithmic AI safety techniques.

#### Limitations (Honest Assessment)

**1. Training-Time Verification**
- TEE GPU excels at **inference** verification
- Training verification is harder:
  - Multi-GPU training requires trusted interconnect
  - Long training jobs increase attack surface
  - Checkpoint integrity across time
- **Future work**: Hybrid approaches (DP training in TEE + attestation)

**2. Side-Channel Attacks**
- TEE doesn't protect against timing, power analysis, etc.
- For ultra-high-stakes applications, need additional defenses
- **Mitigation**: Combine with algorithmic defenses (noise injection, constant-time ops)

**3. Model Correctness vs. Identity**
- TEE proves **which model** ran, not that model is **correct**
- Backdoor in model weights won't be detected
- **Orthogonal**: Need adversarial testing, formal verification separately

**4. Hardware Vulnerabilities**
- TEE hardware can be compromised (Spectre, Meltdown, etc.)
- Single TEE is single point of failure
- **Mitigation**: Multi-TEE consensus, rapid key rotation, defense-in-depth

**5. Trust in Hardware Manufacturer**
- Still must trust NVIDIA, Intel, AMD
- Hardware backdoors possible
- **Mitigation**: Open specifications, independent audits, diverse vendors

#### Open Research Problems

**For the ML Community:**

**1. Efficient Approximate Verification**
- **Question**: Can we verify NN inference with <1% overhead using sampling?
- **Approach**: Verify random subset of computations, statistical guarantees
- **Why TEE helps**: Provides ground truth for calibration

**2. Privacy-Utility Trade-offs**
- **Question**: Optimal balance of DP noise + TEE isolation?
- **Approach**: Formal analysis of combined privacy guarantees
- **Why TEE helps**: Reduces DP noise needed, better utility

**3. Byzantine-Robust Federated Learning**
- **Question**: How many malicious clients can TEE aggregator tolerate?
- **Approach**: TEE enforces robust aggregation rules (median, trimmed mean)
- **Why TEE helps**: Aggregator provably follows honest protocol

**4. Interpretable Attestation**
- **Question**: How to make attestation reports understandable to non-experts?
- **Approach**: User-friendly verification tools, visual dashboards
- **Why it matters**: Bridge security/usability gap

**5. TEE-Assisted Mechanistic Interpretability**
- **Question**: Can we do privacy-preserving circuit discovery?
- **Approach**: Run interpretability tools (ROME, MEMIT) in TEE on sensitive models
- **Why it matters**: Understand proprietary/sensitive models safely

---

### 7. Related Work (1.5 pages)

#### Private Inference (Cryptographic Approaches)

**Homomorphic Encryption:**
- CrypTFlow, CrypTFlow2, Delphi
- **Limitations**: 100-1000x slowdown for deep learning
- **When to use**: Ultra-high security requirements, computational privacy

**Secure Multi-Party Computation:**
- SecureML, MiniONN, Gazelle
- **Limitations**: Communication overhead, round complexity
- **When to use**: Multi-party scenarios, no trusted hardware

**Our position**: TEE GPU is **practical** alternative when:
- Performance matters (real-time inference)
- Hardware trust assumptions acceptable
- Single-party computation sufficient

#### Verifiable Computation

**Zero-Knowledge Proofs:**
- zkSNARKs for ML: zkCNN, vCNN
- **Limitations**: Expensive proof generation (hours for small models)
- **When to use**: Public verifiability needed, computational integrity critical

**Probabilistic Verification:**
- Randomly check subset of computations
- **Limitations**: Statistical guarantees only, partial coverage

**Our position**: TEE attestation provides **cryptographic verifiability** with **negligible overhead** - best of both worlds for practical deployment

#### Model Fingerprinting (Behavioral Verification)

**Fingerprinting Techniques:**
- Lukas et al., "Deep Neural Network Fingerprinting"
- Adi et al., "Turning Your Weakness Into a Strength: Watermarking DNNs"

**Model Extraction/Stealing:**
- Tramèr et al., "Stealing Machine Learning Models via Prediction APIs"
- Jagielski et al., "High Accuracy and High Fidelity Extraction of Neural Networks"

**Limitations of Behavioral Approaches:**
- Indirect (infer identity from behavior)
- Expensive (many queries)
- Gameable (adversary can mimic)
- No real-time guarantees

**Our position**: TEE provides **direct cryptographic proof** of identity, not indirect behavioral inference

#### TEE for Machine Learning

**Prior Work:**
- Slalom (Tramèr & Boneh): TEE for model privacy
- Privado (Tian et al.): TEE for private inference
- LITE (Yudha et al.): Low-cost GPU TEE

**Our contribution**:
- **Comprehensive framework** (not just privacy, but verifiability + auditability)
- **Empirical evaluation** on modern H200 GPU
- **Novel focus**: Runtime verification as infrastructure for AI safety

#### Confidential Computing Platforms

**Industry Efforts:**
- Azure Confidential Computing
- Google Confidential VMs
- AWS Nitro Enclaves

**Academic Systems:**
- dstack (second paper): Zero-trust framework
- Ekiden: Platform for confidential smart contracts

**Our position**: Build on these platforms, focus on **AI-specific verification needs**

---

### 8. Conclusion (0.5 pages)

**Restate Core Message:**
> The AI industry faces a verification crisis. Users cannot cryptographically verify what model they're interacting with, what configuration is being used, or whether outputs are authentic. This lack of verifiability undermines trust, accountability, and safety.

**Our Contribution:**
- **Framework**: Trust hierarchy for AI (Level 0-2 verification)
- **System**: Runtime verifiable AI using TEE GPU
- **Evaluation**: Comprehensive benchmarks showing <7% overhead
- **Insight**: TEE GPU enables practical cryptographic verification for AI

**Impact:**
- Enables **accountable AI** without sacrificing performance
- Provides **infrastructure** for responsible AI deployment
- Empowers **users** to verify instead of blindly trusting
- Unlocks **new applications**: verifiable AI marketplaces, compliant healthcare AI, forensic-ready systems

**Call to Action:**
> Just as HTTPS transformed web security by making trust verifiable, TEE GPU can transform AI by making model identity and inference verifiable. We urge the ML community to:
> 1. Adopt verification-first thinking in system design
> 2. Explore novel applications enabled by hardware-rooted attestation
> 3. Develop complementary techniques (verified training, robust aggregation)
> 4. Push for open standards and diverse hardware vendors

**The Path Forward:**
TEE GPU is not a silver bullet, but a critical building block. Combined with algorithmic advances in alignment, fairness, and interpretability, it provides a foundation for trustworthy AI infrastructure.

---

## Experimental Timeline (4 months)

### Month 1: Infrastructure Setup + Baseline
**Week 1-2:**
- [ ] Setup H200 with TEE enabled
- [ ] Deploy baseline models (Llama-3.1-8B, 70B, Phi-3-14B)
- [ ] Verify reproducibility of Hopper paper results

**Week 3-4:**
- [ ] Run Experiment 5 (Multi-model benchmark) - reproduce baseline
- [ ] Collect initial data for overhead characterization
- [ ] Setup attestation infrastructure

**Deliverable:** Baseline performance numbers, reproducibility confirmed

---

### Month 2: Core Experiments
**Week 5-6:**
- [ ] Experiment 3: Private chat overhead
  - Implement end-to-end encryption
  - Measure TTFT, ITL, TPS, QPS
  - Compare with non-TEE baseline

**Week 7-8:**
- [ ] Experiment 1: Model substitution detection
  - Implement attestation verification
  - Test attack scenarios
  - Measure detection accuracy

**Deliverable:** Core experimental results for main story

---

### Month 3: Extended Experiments + Writing
**Week 9-10:**
- [ ] Experiment 2: Configuration integrity
  - Test config tampering detection
  - Measure overhead
- [ ] Experiment 4: Audit trail (if time permits)
  - Implement tamper-evident logging
  - Measure storage/verification overhead

**Week 11-12:**
- [ ] Draft paper (Sections 1-5)
- [ ] Generate figures and tables
- [ ] Start writing related work

**Deliverable:** Complete draft of experiments + results

---

### Month 4: Polish + Submit
**Week 13-14:**
- [ ] Complete writing (Sections 6-8)
- [ ] Refine experiments based on gaps in writing
- [ ] Create compelling figures/visualizations

**Week 15-16:**
- [ ] Internal review + revisions
- [ ] Proofread for clarity
- [ ] Submit to ICML

**Deliverable:** Camera-ready submission

---

## Key Metrics to Report

### Performance Metrics
- **Latency**: TTFT (ms), ITL (ms)
- **Throughput**: TPS (tokens/s), QPS (queries/s)
- **Overhead**: % increase over non-TEE baseline
- **Breakdown**: Data transfer vs. computation vs. attestation

### Security Metrics
- **Detection Rate**: % of attacks detected
- **False Positives**: Incorrect attack detections
- **Attestation Time**: Time to generate + verify (ms)
- **Audit Efficiency**: Time to verify N log entries

### System Metrics
- **Storage**: Bytes per attestation/log entry
- **Memory**: TEE memory overhead
- **Scalability**: QPS as function of concurrent users

---

## Datasets to Use

### For Chat/Inference Benchmarks:
1. **ShareGPT**: Realistic conversational data (used in Hopper paper)
2. **LMSYS-Chat**: Multi-turn conversations with diverse lengths
3. **Anthropic HH-RLHF**: Helpful/harmless conversations

### For Bias/Fairness Testing:
1. **BOLD**: Bias in Open-ended Language Generation Dataset
2. **WinoBias**: Gender bias in coreference resolution
3. **StereoSet**: Stereotypical bias across domains

### For Model Fingerprinting:
1. **MMLU**: Multi-task benchmark (model capability fingerprint)
2. **TruthfulQA**: Model behavior characterization

---

## Related Work to Cite

### Private Inference (Crypto):
- CrypTFlow2 (Rathee et al., 2020)
- Delphi (Mishra et al., 2020)
- Gazelle (Juvekar et al., 2018)

### Verifiable Computation:
- zkCNN (Liu et al., 2021)
- vCNN (Zhang et al., 2020)
- Probabilistic verification (Wahby et al., 2018)

### Model Fingerprinting:
- Lukas et al., "Deep Neural Network Fingerprinting" (2019)
- Tramèr et al., "Stealing Machine Learning Models" (2016)

### TEE for ML:
- Slalom (Tramèr & Boneh, 2019)
- LITE (Yudha et al., 2022)
- Privado (Tian et al., 2022)

### TEE GPU Performance:
- **Base paper**: "Confidential Computing on NVIDIA Hopper GPUs" (2409.03992v4)
- **Framework**: dstack (2509.11555v1)

### AI Safety/Governance:
- Model Cards (Mitchell et al., 2019)
- EU AI Act (2024)
- Bias benchmarks (Nadeem et al., 2021)

---

## Collaboration Opportunities

### Domain Expertise Needed:
1. **Fairness/Bias**: For experiment 2, need fairness researcher to design meaningful tests
2. **Privacy**: For formal privacy analysis of attestation protocol
3. **Security**: For threat modeling and side-channel analysis
4. **Systems**: For optimizing TEE GPU performance

### Potential Collaborators:
- Fairness researchers at your institution
- Privacy/crypto researchers (for formal guarantees)
- Industry partners (for real-world deployment case studies)
- TEE experts (Intel, NVIDIA, AMD)

---

## Questions to Resolve

### Technical:
1. **Attestation granularity**: Per-query or batched?
2. **Key management**: How to distribute verification keys to users?
3. **Failure handling**: What if TEE crashes mid-inference?
4. **Multi-GPU**: How to extend to multi-GPU serving?

### Experimental:
1. **Dataset selection**: ShareGPT vs. LMSYS vs. custom?
2. **Attack simulation**: How realistic should attacks be?
3. **Baseline comparison**: Compare with what (plain HTTPS? Local execution?)
4. **User study**: Do we need human evaluation of verifiability UX?

### Writing:
1. **Positioning**: Security conference vs. ML conference tone?
2. **Depth vs. breadth**: Deep dive on 2-3 experiments or broad coverage?
3. **Controversial stance**: How strongly to criticize current AI industry practices?
4. **Evaluation criteria**: What makes "good enough" verification?

---

## Success Criteria

### For ICML Acceptance:
- [ ] **Novel contribution**: Framework for trust hierarchy in AI
- [ ] **Strong empirical work**: Comprehensive benchmarks on H200
- [ ] **Clear story**: Verification crisis → TEE solution → evidence
- [ ] **Honest limitations**: What TEE doesn't solve
- [ ] **Research agenda**: Open problems for ML community

### For Broader Impact:
- [ ] **Practitioner-friendly**: Others can reproduce/deploy
- [ ] **Industry relevance**: Addresses real pain points
- [ ] **Policy impact**: Informs AI governance discussions
- [ ] **Community building**: Sparks research in hardware-assisted AI safety

---

## Notes and Ideas

### Potential Additional Experiments:
- **Multi-party verification**: Multiple users verify same model simultaneously
- **Continuous monitoring**: Detect model drift over time using attestation history
- **Cross-platform**: Compare Intel TDX vs. AMD SEV vs. NVIDIA H100/H200
- **Energy efficiency**: Power consumption of TEE vs. non-TEE

### Future Work Directions:
- **Verified training**: Extend attestation to training time
- **Hybrid verification**: Combine TEE with cryptographic proofs for best of both
- **Decentralized attestation**: Blockchain-anchored attestation logs
- **User-friendly tools**: Browser extensions for automatic verification

### Positioning Strategies:
- **For ML audience**: Emphasize AI safety applications, performance, research problems
- **For security audience**: Emphasize threat models, attestation protocol, formal guarantees
- **For policy audience**: Emphasize accountability, compliance, governance

---

## Key Takeaways for Discussion

1. **Main story**: Runtime verifiability is missing in AI, TEE GPU makes it practical
2. **Novel contribution**: Trust hierarchy framework (Level 0-2)
3. **Strong evidence**: Comprehensive H200 benchmarks showing <7% overhead
4. **Honest limitations**: TEE is infrastructure, not complete solution
5. **Research agenda**: Open problems for ML community

**The controversial hook:**
> "The AI industry tells users to trust them. We show how to verify them instead."
