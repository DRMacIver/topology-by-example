---
name: Locally orderable spaces are locally Hausdorff
kind: implication
hypotheses: [locally-orderable]
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.LocallyOrderableSpace.locally_hausdorff
---
## Statement

Locally orderable spaces are locally Hausdorff.

## Proof

Every orderable neighbourhood is Hausdorff. For two points $a < b$ in the
neighbourhood, cut at any intermediate point to get disjoint open rays
containing $a$ and $b$ respectively. If there is no intermediate point, use
the rays $(-\infty,b)$ and $(a,\infty)$. $\blacksquare$
