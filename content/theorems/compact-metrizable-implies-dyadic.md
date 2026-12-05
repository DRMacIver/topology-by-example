---
name: Compact metrizable spaces are dyadic
kind: implication
hypotheses:
- compact
- metrizable
conclusion: dyadic
status: lean
lean: TopologyByExample.CompactHausdorff.compact_metrizable_dyadic
---
## Statement

Every [compact](../properties/compact.md) [metrizable](../properties/metrizable.md) space is [dyadic](../properties/dyadic.md).

## Proof

By the Hausdorff–Alexandroff theorem, every nonempty compact metrizable space is a continuous image of the Cantor set $\{0,1\}^{\mathbb{N}}$. $\blacksquare$
