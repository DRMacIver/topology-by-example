---
name: Nontrivial connected linearly orderable spaces have a cut point
kind: implication
hypotheses: [connected, ~subsingleton, linearly-orderable]
conclusion: has-cut-point
status: lean
lean: TopologyByExample.hasCutPoint_of_linearlyOrderable
---
## Statement

A [connected](../properties/connected.md) [linearly orderable](../properties/linearly-orderable.md)
space with at least two points has a [cut point](../properties/has-cut-point.md).

## Proof

Choose $a < b$ in a compatible order. If no point lay strictly between them,
the open rays $(-\infty,b)$ and $(a,\infty)$ would separate the space.
Choose $p$ with $a < p < b$. The rays $(-\infty,p)$ and $(p,\infty)$ now
separate the complement of $p$. $\blacksquare$
