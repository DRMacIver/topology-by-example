---
name: Metrizable spaces are Hausdorff
kind: implication
hypotheses: [metrizable]
conclusion: t2
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000032, T000086, T000407, T000408]
  mathlib: TopologicalSpace.t2Space_of_metrizableSpace
---
## Statement

Every metrizable space is Hausdorff.

## Proof

Let $d$ be a metric inducing the topology of $X$, and let $x \ne y$ in $X$, so
that $r = d(x, y) > 0$. The balls $B(x, r/2)$ and $B(y, r/2)$ are open
neighbourhoods of $x$ and $y$. They are disjoint: a common point $z$ would give
$r \le d(x, z) + d(z, y) < r$. $\blacksquare$
