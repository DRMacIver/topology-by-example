---
name: Weakly compact sets are norm bounded
order: 30
status: lean
lean: TopologyByExample.WeakHilbert.norm_bounded_of_isCompact
references:
  - {source: kehle-2025, locator: 'Theorem 2.31'}
---
## Statement

Each weakly compact subset $K\subseteq H$ is bounded in the norm.

## Proof

Write $Jx$ for the functional $y\mapsto\langle x,y\rangle$. For each
$y\in H$ the set $\{Jx(y):x\in K\}$ is compact in $\mathbb R$, so the
family of functionals is pointwise bounded. If their norms were unbounded,
we could choose $x_n\in K$ with $\lVert Jx_n\rVert>n$. The uniform
boundedness principle applied to $(Jx_n)$ on the Banach space $H$ rules
this out. By the [Riesz isometry](riesz-correspondence.md),
$\lVert x\rVert=\lVert Jx\rVert$ for every $x\in K$. $\blacksquare$
