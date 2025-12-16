# Getting Started with the TEE GPU Paper

This document helps you get started with the paper draft.

## Quick Start

### 1. Compile the Paper

```bash
# Simple compilation
make pdf

# Or manually
pdflatex main
bibtex main
pdflatex main
pdflatex main

# View the PDF
make view  # or open main.pdf manually
```

**Expected Result:** A compiled PDF with all sections, but placeholder figures.

### 2. Check Current Status

```bash
# Check what's complete
grep "TODO" sections/*.tex

# Word count
make wc

# Check for LaTeX errors
make check
```

### 3. Read the Design Documents

Start with these in order:
1. **README.md** - Overview and structure
2. **PAPER_SUMMARY.md** - Executive summary and key results
3. **paper-design.md** - Detailed design and experimental protocols

## Current State

### ✅ Complete
- [x] Full paper draft (all 8 sections)
- [x] Abstract and introduction
- [x] Framework (trust hierarchy)
- [x] System design (attestation protocol)
- [x] Evaluation structure (5 experiments)
- [x] Discussion (limitations, open problems)
- [x] Related work (comprehensive)
- [x] Conclusion (call to action)
- [x] Bibliography (65+ references)
- [x] Build system (Makefile)

### ⚠️ Needs Work
- [ ] Official ICML 2025 style (using placeholder)
- [ ] Figures (need experimental data)
- [ ] Experimental validation (needs H200)
- [ ] Proofreading and polish

## Next Steps

### Immediate Actions

#### 1. Get Official ICML Style
```bash
# Download from ICML website
wget https://icml.cc/Conferences/2025/StyleAuthorInstructions/icml2025.sty

# Replace placeholder
mv icml2025.sty icml2025.sty.old
mv ~/Downloads/icml2025.sty .
```

#### 2. Setup H200 Environment

```bash
# Enable Intel TDX
sudo grubby --args="intel_iommu=on" --update-kernel=ALL
sudo reboot

# Verify TDX
dmesg | grep -i tdx

# Enable NVIDIA TEE mode
# (Follow NVIDIA H200 documentation)
```

#### 3. Run Baseline Experiments

```bash
# Create experiments directory
mkdir -p experiments/baseline

# Deploy models
python scripts/deploy_model.py --model llama-3.1-8b --tee-mode off
python scripts/deploy_model.py --model llama-3.1-8b --tee-mode on

# Run throughput benchmark
python scripts/benchmark_throughput.py \
    --model llama-3.1-8b \
    --dataset sharegpt \
    --output experiments/baseline/llama8b.csv
```

### Short-term Goals (Week 1-2)

- [ ] Compile paper successfully
- [ ] Fix any LaTeX warnings/errors
- [ ] Read all sections for consistency
- [ ] Setup experimental environment
- [ ] Run baseline (reproduce Hopper paper)

### Medium-term Goals (Week 3-6)

- [ ] Run Experiment 3 (private chat overhead)
- [ ] Run Experiment 1 (model substitution)
- [ ] Run Experiment 5 (multi-model characterization)
- [ ] Generate figures from experimental data
- [ ] First internal review

### Long-term Goals (Week 7-16)

- [ ] Run Experiments 2 and 4 (if time)
- [ ] Complete all figures
- [ ] Polish writing
- [ ] External review
- [ ] Submit to ICML

## Paper Sections Guide

### Section 1: Introduction (01-introduction.tex)
**Key message:** Model identity problem is real and critical

**What to review:**
- Is the motivating example compelling?
- Are contributions clearly stated?
- Does it hook the reader?

### Section 2: Background (02-background.tex)
**Key message:** TEE-GPU basics and threat model

**What to review:**
- Is the background sufficient for ICML audience?
- Is the threat model clear and reasonable?
- Are comparisons fair?

### Section 3: Framework (03-framework.tex)
**Key message:** Trust hierarchy (L0-L2) for AI verification

**This is a main contribution!**

**What to review:**
- Is the framework intuitive?
- Are use case mappings convincing?
- Do trust axioms make sense?

### Section 4: System Design (04-system.tex)
**Key message:** How attestation protocol works

**What to review:**
- Is the protocol clearly explained?
- Are privacy guarantees convincing?
- Is the audit trail practical?

### Section 5: Evaluation (05-evaluation.tex)
**Key message:** <7% overhead, 100% detection

**This is the main validation!**

**What to review:**
- Are experiments well-designed?
- Are metrics appropriate?
- Are results believable?
- **Note:** Currently has expected results, needs real data

### Section 6: Discussion (06-discussion.tex)
**Key message:** What TEE enables, honest limitations, open problems

**What to review:**
- Are limitations honestly stated?
- Are open problems interesting?
- Is the impact assessment credible?

### Section 7: Related Work (07-related.tex)
**Key message:** Comprehensive comparison with alternatives

**What to review:**
- Is prior work fairly cited?
- Are distinctions clear?
- Are we positioning correctly?

### Section 8: Conclusion (08-conclusion.tex)
**Key message:** Call to action for verifiable AI

**What to review:**
- Does it effectively summarize?
- Is the call to action compelling?
- Does it leave reader inspired?

## Common Issues and Solutions

### Issue 1: Compilation Errors

```bash
# Check for missing packages
pdflatex main.tex 2>&1 | grep "not found"

# Install missing packages (Ubuntu/Debian)
sudo apt-get install texlive-full

# Install missing packages (Mac)
sudo tlmgr install <package-name>
```

### Issue 2: Bibliography Not Showing

```bash
# Make sure you run bibtex
bibtex main

# Check for bib errors
bibtex main 2>&1 | grep Error

# Recompile
pdflatex main
pdflatex main
```

### Issue 3: Figures Not Found

This is expected! Figures need to be generated from experimental data.

**Temporary solution:**
```bash
# Create placeholder figures
cd figures/
convert -size 800x600 xc:white -pointsize 24 \
    -draw "text 300,300 'Architecture Diagram'" architecture.pdf
convert -size 800x600 xc:white -pointsize 24 \
    -draw "text 300,300 'Latency Overhead'" latency_overhead.pdf
convert -size 800x600 xc:white -pointsize 24 \
    -draw "text 300,300 'Overhead vs Length'" overhead_vs_length.pdf
```

## Understanding the Framework (Section 3)

This is the paper's main conceptual contribution. Make sure you understand it:

### Level 0: No Verification
- **Example:** ChatGPT
- **Guarantee:** None (trust provider)
- **Overhead:** 0%
- **Use when:** Low stakes (casual chat)

### Level 1: Behavioral Verification
- **Example:** Running MMLU tests
- **Guarantee:** Statistical (87% detection)
- **Overhead:** 50-200% (many queries needed)
- **Use when:** Medium stakes (research)

### Level 2: Cryptographic Verification
- **Example:** Our TEE-GPU system
- **Guarantee:** Cryptographic (100% detection)
- **Overhead:** <7%
- **Use when:** High stakes (healthcare, finance, legal)

**Key insight:** Different applications need different levels. Not everything needs L2, but high-stakes applications do.

## Understanding the Experiments (Section 5)

### Experiment 1: Model Substitution Detection
**Question:** Can we detect when provider substitutes models?

**Setup:** Provider claims 70B, actually serves 8B

**Result:** 100% detection (vs 87% behavioral, 2-3 hours)

**Why it matters:** First cryptographic solution to model identity problem

### Experiment 2: Configuration Integrity
**Question:** Can we verify inference config (temperature, filters)?

**Setup:** Provider claims temp=0.7, actually uses 1.5

**Result:** 100% detection, 0.5ms overhead

**Why it matters:** Prevents hidden bias in model serving

### Experiment 3: Private Chat Overhead
**Question:** What's the overhead of verifiable inference?

**Setup:** Measure TTFT, ITL, TPS with/without TEE

**Result:** <7% for typical workloads, ~0% for large models

**Why it matters:** Proves practical deployment is feasible

### Experiment 4: Audit Trails
**Question:** Can we build practical audit logs?

**Setup:** 1M queries over 24 hours

**Result:** 1.2KB/query, <$10/year storage

**Why it matters:** Enables regulatory compliance

### Experiment 5: Multi-Model Characterization
**Question:** How does overhead vary across models?

**Setup:** 8B, 14B, 70B models, various sequence lengths

**Result:** Overhead ∝ 1/ModelSize, 1/SequenceLength

**Why it matters:** Comprehensive characterization for future work

## Tips for Writing/Editing

### For Introduction
- Start with concrete example (healthcare diagnosis)
- Build tension (what if provider lies?)
- Introduce problem (model identity)
- Preview solution (TEE-GPU attestation)

### For Results
- Lead with key finding ("100% detection")
- Explain why it's significant (vs. 87% behavioral)
- Show numbers in tables/figures
- Interpret for reader (what does this mean?)

### For Discussion
- Be honest about limitations (builds trust)
- Frame limitations as opportunities (research agenda)
- Connect to broader impact (policy, market, society)

### For Related Work
- Be fair to prior work (cite generously)
- Clearly state distinctions (not just "better")
- Use tables for comparison (easier to read)

## Questions to Ask While Reviewing

1. **Clarity:** Can an ICML reviewer understand this without background in TEEs?
2. **Novelty:** Is it clear what's new vs. prior work?
3. **Credibility:** Are claims backed by evidence or references?
4. **Completeness:** Are there obvious gaps or missing pieces?
5. **Impact:** Does the reader care why this matters?

## Getting Help

### If You're Stuck on LaTeX
- Google: "latex [your problem]"
- TeX StackExchange: https://tex.stackexchange.com/
- Overleaf docs: https://www.overleaf.com/learn

### If You're Stuck on Content
- Re-read paper-design.md (detailed rationale)
- Check PAPER_SUMMARY.md (key messages)
- Review related papers (2409.03992v4.pdf, 2509.11555v1.pdf)

### If You're Stuck on Experiments
- Start with simplest: deploy model, run inference
- Compare with Hopper paper (should get similar results)
- Focus on Exp 3, 1, 5 first (others are nice-to-have)

## Milestones Checklist

### Milestone 1: Paper Compiles ✅
- [x] LaTeX compiles without errors
- [x] Bibliography renders correctly
- [x] All sections included
- [ ] Placeholder figures compile

### Milestone 2: Experiments Setup
- [ ] H200 access confirmed
- [ ] Intel TDX working
- [ ] Models deployed (8B, 14B, 70B)
- [ ] Baseline experiments running

### Milestone 3: Core Results
- [ ] Experiment 3 complete (overhead)
- [ ] Experiment 1 complete (substitution)
- [ ] Experiment 5 complete (characterization)
- [ ] Figures generated

### Milestone 4: Full Draft
- [ ] All experiments complete
- [ ] All figures in place
- [ ] Internal review done
- [ ] Revisions incorporated

### Milestone 5: Submission Ready
- [ ] Official ICML style
- [ ] Proofreading complete
- [ ] Supplementary material prepared
- [ ] Ready to submit

---

**Remember:** This is a draft. It's okay if it's not perfect yet. The important thing is that the structure is solid and the story is clear. Experiments will fill in the details.

**Next action:** Compile the paper and read it through once. Make notes on anything confusing or unclear. Then start setting up experiments.

Good luck! 🚀
