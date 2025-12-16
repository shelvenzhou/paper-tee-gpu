# Figures for TEE GPU Paper

This directory contains figures referenced in the paper. These are placeholders that need to be generated from experimental data.

## Required Figures

### Figure 1: System Architecture (architecture.pdf)
- **Location:** Section 4 (System Design)
- **Content:** High-level system architecture showing User Client → TEE Gateway → Model Server flow
- **Tool:** Draw using draw.io, PowerPoint, or TikZ
- **Components to show:**
  - User Client (browser/app)
  - TEE Gateway (Intel TDX)
  - Model Server (NVIDIA H200 TEE)
  - Attestation Service
  - Audit Log
  - Arrows showing encrypted communication

### Figure 2: Latency Overhead (latency_overhead.pdf)
- **Location:** Section 5.3 (Experiment 3)
- **Content:** Bar chart showing TTFT and ITL overhead for different models
- **Tool:** matplotlib or gnuplot
- **Data needed:** Experimental results from H200
- **X-axis:** Model size (8B, 14B, 70B)
- **Y-axis:** Overhead percentage
- **Bars:** TTFT overhead, ITL overhead, side by side

### Figure 3: Overhead vs. Sequence Length (overhead_vs_length.pdf)
- **Location:** Section 5.5 (Experiment 5)
- **Content:** Line graph showing how overhead decreases with sequence length
- **Tool:** matplotlib or gnuplot
- **Data needed:** Throughput overhead for sequences 100-2000 tokens
- **X-axis:** Sequence length (tokens)
- **Y-axis:** Overhead percentage
- **Lines:** One line per model (8B, 14B, 70B)

## Generating Figures

After running experiments:

```bash
# Example using matplotlib
python scripts/plot_latency_overhead.py --data results/exp3_overhead.csv --output figures/latency_overhead.pdf

python scripts/plot_overhead_vs_length.py --data results/exp5_characterization.csv --output figures/overhead_vs_length.pdf
```

## Placeholder Generation

For draft compilation without experimental data, create placeholder PDFs:

```bash
# Generate empty placeholder
convert -size 800x600 xc:white -pointsize 24 -draw "text 300,300 'Placeholder Figure'" placeholder.pdf
```

Or simply draw rectangles with labels in your preferred tool.

## Figure Format Requirements (ICML)

- **Format:** PDF or PNG (vector preferred)
- **Resolution:** 300 DPI minimum for raster images
- **Colors:** Use colorblind-friendly palette
- **Fonts:** Embed all fonts
- **Size:** Figures should fit in column width (3.25") or full page width (6.75")
