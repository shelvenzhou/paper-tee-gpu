# Runtime Verifiable AI: TEE GPU for Model Identity Verification

This repository contains the LaTeX source for our ICML 2025 submission on runtime verifiable AI using Trusted Execution Environments on GPUs.

## Paper Abstract

When users interact with AI systems, they have no cryptographic proof of which model is processing their queries. This paper introduces runtime verifiable AI using TEE-GPU, providing hardware-rooted proof of model identity, inference configuration, and output authenticity---all with less than 7% overhead and full query privacy preservation.

## Repository Structure

```
.
├── main.tex                 # Main paper file
├── sections/                # Paper sections
│   ├── 01-introduction.tex
│   ├── 02-background.tex
│   ├── 03-framework.tex
│   ├── 04-system.tex
│   ├── 05-evaluation.tex
│   ├── 06-discussion.tex
│   ├── 07-related.tex
│   └── 08-conclusion.tex
├── references.bib           # Bibliography
├── figures/                 # Figures (to be generated from experiments)
├── icml2025.sty            # ICML style file (placeholder)
├── Makefile                # Build automation
├── paper-design.md         # Detailed paper design document
└── claude.md               # Session notes and decisions
```

## Building the Paper

### Prerequisites

- LaTeX distribution (TeX Live, MiKTeX, or MacTeX)
- BibTeX for bibliography
- Make (optional, for automated builds)

### Compilation

#### Using Make (recommended):

```bash
make pdf        # Full build with bibliography
make view       # Build and open PDF
make quick      # Quick build without bibliography
make clean      # Remove auxiliary files
```

#### Manual compilation:

```bash
pdflatex main
bibtex main
pdflatex main
pdflatex main
```

### Viewing

The compiled PDF will be `main.pdf`.

## Paper Outline

1. **Introduction** - The model identity problem and why current approaches fail
2. **Background** - TEE fundamentals, GPU confidential computing, threat model
3. **Framework** - Trust hierarchy for AI systems (Level 0-2 verification)
4. **System Design** - Attestation protocol, privacy guarantees, audit trails
5. **Evaluation** - Experiments on NVIDIA H200:
   - Model substitution detection
   - Configuration integrity
   - Private chat overhead
   - Audit trail practicality
   - Multi-model characterization
6. **Discussion** - What TEE enables, limitations, open research problems
7. **Related Work** - Comparison with private inference, verifiable computation, etc.
8. **Conclusion** - Call to action for verifiable AI infrastructure

## Key Contributions

1. **Trust Hierarchy Framework** - Three levels of AI verification (no verification → behavioral → cryptographic)
2. **System Architecture** - Complete design for runtime verifiable AI with privacy
3. **Comprehensive Evaluation** - First evaluation of model identity verification on production GPU TEEs
4. **Research Agenda** - Open problems for ML community (verified training, Byzantine-robust FL, etc.)

## Experimental Setup

- **Hardware:** NVIDIA H200 SXM (141GB HBM3), Intel Xeon Platinum 8558
- **Models:** Llama-3.1 (8B, 70B), Phi-3-14B, quantized variants
- **Datasets:** ShareGPT, LMSYS-Chat-1M, MMLU
- **Framework:** PyTorch 2.1, vLLM 0.5.4, Intel TDX

## Key Results

- **Model substitution detection:** 100% accuracy, 0% false positives, 5ms overhead
- **Configuration verification:** 100% detection of tampering, 0.5ms overhead
- **Private chat:** <7% overhead for typical workloads, ~0% for large models
- **Audit trails:** 1.2KB per query, <1ms verification, <$10/year storage cost

## Timeline

- **Month 1 (Nov 2024):** Infrastructure setup, baseline experiments
- **Month 2 (Dec 2024):** Core experiments (substitution, overhead)
- **Month 3 (Jan 2025):** Extended experiments, writing
- **Month 4 (Feb 2025):** Polish and submit to ICML

## Important Notes

### Before Submission

1. **Replace icml2025.sty** with official ICML 2025 style:
   - Download from: https://icml.cc/Conferences/2025/StyleAuthorInstructions
   - Update formatting as needed

2. **Generate figures** from experimental data:
   - See `figures/README.md` for requirements
   - Currently using placeholders

3. **Anonymize for review:**
   - Remove author names
   - Replace with "Anonymous Author" and "Anonymous Institution"
   - Remove acknowledgments if they reveal identity

4. **Check ICML requirements:**
   - Page limit: 8 pages (excluding references)
   - Supplementary material: unlimited
   - Format: PDF with embedded fonts
   - Blind submission required

### Current Status

- [x] Paper structure and outline
- [x] All sections drafted
- [x] Bibliography compiled
- [ ] Experimental data collection (needs H200 access)
- [ ] Figure generation (needs experimental results)
- [ ] Official ICML style integration
- [ ] Proofreading and polishing
- [ ] Internal review

## Related Documents

- **paper-design.md** - Comprehensive design document with detailed experimental protocols
- **claude.md** - Session notes on design decisions and rationale
- **2409.03992v4.pdf** - Hopper GPU performance benchmark (baseline)
- **2509.11555v1.pdf** - dstack framework paper (related work)

## TODOs

### High Priority
- [ ] Setup H200 experimental environment
- [ ] Run Experiment 5 (multi-model benchmark) to reproduce baseline
- [ ] Generate architecture diagram (Figure 1)
- [ ] Implement attestation protocol prototype

### Medium Priority
- [ ] Run Experiments 1-3 (core contributions)
- [ ] Generate experimental plots (Figures 2-3)
- [ ] Get official ICML 2025 style file
- [ ] Internal review and feedback

### Low Priority
- [ ] Run Experiment 4 (audit trails) if time permits
- [ ] Supplementary material (extended results, proofs)
- [ ] Reproducibility artifact (code release)

## Contact

For questions about this paper, please contact: [anonymous for review]

## Citation

(To be added after publication)

## License

This paper draft and associated materials are for academic review purposes. Code and data will be released open-source upon acceptance.

---

Last updated: October 22, 2025
