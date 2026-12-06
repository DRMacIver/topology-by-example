---
name: Compact metrizable spaces are Eberlein compact
kind: implication
hypotheses:
- compact
- metrizable
conclusion: eberlein-compact
status: lean
lean: TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact
---
## Statement

Every [compact](../properties/compact.md) [metrizable](../properties/metrizable.md) space is [Eberlein compact](../properties/eberlein-compact.md).

## Proof

Fix a compatible metric $d$ and, when $X$ is nonempty, a dense sequence $(d_n)_{n \in \mathbb{N}}$. The continuous map $e(x)(n) = \frac{1}{n+1} \min(d(x, d_n), 1)$ into $c_0(\mathbb{N})$ is injective by density of $(d_n)$, hence an embedding by compactness. $\blacksquare$
