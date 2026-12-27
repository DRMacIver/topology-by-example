---
name: "A rank for the specialization order"
kind: general
concerns: {properties: [weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.exists_rank
---
## Statement

If $X$ is [weakly σ-discrete](../properties/weakly-sigma-discrete.md), there is a map $r:X\to\mathbb N$
such that $r(x)<r(y)$ whenever $x\ne y$ and $x\in\overline{\{y\}}$.

## Proof

Let $r(x)$ be the index of the first discrete layer containing
$x$. If $x\in\overline{\{y\}}$, the closed initial union ending
at $r(y)$ contains $x$. Thus $r(x)\le r(y)$. In case of equality
an open set isolating $x$ in the common layer must also contain
$y$, which forces $x=y$. $\blacksquare$
