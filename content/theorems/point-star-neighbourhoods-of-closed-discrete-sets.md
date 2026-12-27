---
name: 'Point selections that meet prescribed neighbourhoods'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.hit_discrete
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
or [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
Let $(d_i)_{i\in I}$ be distinct points of a closed discrete subset
$D\subseteq X$, and let $U_i$ be an open neighbourhood of $d_i$ for
each $i$. There exists a finite or countable set, respectively,
meeting every $U_i$.

## Proof

Choose open $V_i\subseteq U_i$ with $V_i\cap D=\{d_i\}$.
The set of all $d_i$ is closed, since every subset of $D$ is closed
in $D$ and $D$ is closed in $X$. Add its complement to the $V_i$ to
form an open cover and choose a set of the prescribed size with full
star. This set must meet $V_i$, the only cover member containing $d_i$. $\blacksquare$
