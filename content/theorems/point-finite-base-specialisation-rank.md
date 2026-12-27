---
name: "A rank for specialisation"
kind: general
concerns: {properties: [point-finite-base]}
status: lean
lean: TopologyByExample.HasPointFiniteBase.exists_rank
---
## Statement

If $X$ has a [point-finite base](../properties/point-finite-base.md),
there is an increasing function $r:X\to\mathbb N$ for the
[specialisation preorder](../glossary/specialisation-preorder.md)
such that $x\le y$ and $r(x)=r(y)$ imply $y\le x$.

## Proof

Let $r(x)$ count the basic open sets containing $x$. If $x\le y$,
the family at $x$ is contained in that at $y$. If their sizes agree,
the two finite families coincide, so $x$ and $y$ belong to the same
open sets. $\blacksquare$
