# Literature Survey: Biconnected Polish Spaces

Recorded 13 December 2026. Initial literature survey via OpenAlex and web search, centred on papers citing Lipham (2018) and Abry–Dijkstra–van Mill (2007), to seed examples, properties, and theorems for the WIP monograph *Biconnected Polish Spaces*.

## 1. Core citation graph

### Lipham (2018) and citing papers
- **D. S. Lipham (2018)**, *Widely-connected sets in the bucket-handle continuum*, Fund. Math. 240, 161–174 (https://doi.org/10.4064/fm378-3-2017, https://openalex.org/W2552310049).
  Constructs a completely metrizable widely-connected plane set (answering Erdős–Cook and Mioduszewski) and poses Question 1: whether every separable completely metrizable biconnected space has a dispersion point (`TBE-OP-0169`).
- **D. S. Lipham (2018)**, *On indecomposability of $\beta X$*, Topology Appl. (https://doi.org/10.1016/j.topol.2018.05.003, https://openalex.org/W2804758738).
- **D. S. Lipham (2018)**, *Embedding irreducible connected sets*, arXiv:1804.05440 (https://doi.org/10.48550/arxiv.1804.05440, https://openalex.org/W2807359375).
- **D. S. Lipham (2020)**, *Dispersion points and rational curves*, Proc. AMS (https://doi.org/10.1090/proc/14920, arXiv:1904.04463, https://openalex.org/W2982951239).
  Constructs a **planar, completely metrizable biconnected space with a dispersion point** embeddable in a rational curve (answering Grispolakis's question), alongside a completely metrizable indecomposable plane set.
- **J. J. Dijkstra & D. S. Lipham (2020/2021)**, *On cohesive almost zero-dimensional spaces*, Canad. Math. Bull. 64(2), 429–441 (https://doi.org/10.4153/s0008439520000545, arXiv:2002.07010, https://openalex.org/W3005963735).
  Shows closed $\sigma$-$C$-sets in almost zero-dimensional spaces are $C$-sets, every cohesive almost zero-dimensional space is nowhere rational, and constructs a **rim-discrete connected space with a dispersion point**.
- **S. M. Corson (2024)**, *A widely connected topological space made from diamond*, European J. Math. (https://doi.org/10.1007/s40879-024-00735-3, https://openalex.org/W3042394274).

### One-point connectifications, Erdős space, and cohesive punctures
- **M. Abry, J. J. Dijkstra & J. van Mill (2007)**, *On one-point connectifications*, Topology Appl. (https://openalex.org/W2126881241).
  Establishes the one-point connectification framework for cohesive almost zero-dimensional spaces (every one-point connectification of a totally disconnected Polish space is a biconnected space with a dispersion point).
- **J. J. Dijkstra & J. van Mill (2010)**, *Erdős space and homeomorphism groups of manifolds*, Mem. AMS (https://doi.org/10.1090/s0065-9266-10-00579-x, https://openalex.org/W2109276927).
  Foundational theory of $\mathfrak{E}_c$, almost zero-dimensionality, cohesion, and homeomorphism-group actions.
- **D. S. Lipham (2019)**, *Compactification of cut-point spaces*, arXiv:1909.10646 (https://doi.org/10.48550/arxiv.1909.10646, https://openalex.org/W2975020538).
- **D. S. Lipham (2020)**, *A note on the topology of escaping endpoints*, Ergodic Theory Dynam. Systems (https://doi.org/10.1017/etds.2019.111, https://openalex.org/W2999742417) and **D. S. Lipham (2025)**, *Erdős space in Julia sets*, Bull. LMS (https://doi.org/10.1112/blms.70131, https://openalex.org/W3156677968).
  Natural dynamical appearances of $\mathfrak{E}_c \cup \{\infty\}$ as escaping endpoints plus infinity in exponential Julia sets.
- **D. S. Lipham (2021)**, *A characterization of Erdős space factors*, Israel J. Math. 246, 395–402 (https://doi.org/10.1007/s11856-021-2251-9, https://openalex.org/W4200434916).
- **D. S. Lipham (2023)**, *A dichotomy for spaces near dimension zero*, Topology Appl. (https://doi.org/10.1016/j.topol.2023.108611, https://openalex.org/W4378978199).
- **A. Gutek (1980)**, *A connected space with a dispersion point without fixed-point property*, Colloq. Math.
  Classical reference on dispersion-point spaces failing the fixed-point property (motivates `TBE-OP-4947` in the Polish setting).

## 2. Candidate example families for the monograph

1. **Already formalised in `content/spaces/`:**
   - `complete-erdos-dispersion-space` ($\mathfrak{E}_c \cup \{p\}$, $\dim \le 1$, not rigid)
   - `dispersion-point-double` (two copies of $\mathfrak{E}_c \cup \{p\}$ glued at $p$ and $q$, $\dim \le 1$, non-liftable map to $S^1$)
   - `clopen-dispersion-tree` (puncture has no countable clopen $\pi$-base)
   - `high-dim-dispersion-polish-space` (collapsed $Y \times Z$ over RSW space; not weakly infinite-dimensional)
2. **High-priority constructions to build next:**
   - **Clopen-hitting quotient functor $Y / T$** applied to $n$-dimensional, countable-dimensional, and weakly infinite-dimensional totally disconnected Polish spaces (to populate the intermediate dimension strata).
   - **Rigid and finite-symmetry dispersion-point Polish spaces** (encoding asymmetric trees or rigid totally disconnected Polish fibers into $Y / T$, and doubling/wedging to obtain $\mathbb{Z}/2\mathbb{Z}$, finite, and countable homeomorphism groups).
   - **Polish dispersion-point space failing FPP** (Polish analogue of Gutek's construction, targeting `TBE-OP-4947`).
   - **Planar / rational-curve-embeddable Polish dispersion-point space** (Lipham 2020) and **rim-discrete / almost zero-dimensional puncture** variants (Dijkstra–Lipham 2020).

---

This note was written by Antigravity (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
