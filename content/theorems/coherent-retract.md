---
name: Retracts of coherent spaces are coherent
kind: general
concerns:
  properties: [coherent]
status: lean
lean: TopologyByExample.coherentSpace_of_retract
---
## Statement

Every retract of a [coherent](../properties/coherent.md) space is coherent.

## Proof

Let $s:X\to Y$ and $r:Y\to X$ be continuous with $r\circ s$ the identity
on $X$, and suppose $Y$ is coherent. For a compact saturated subset $K$
of $X$ let $K^*$ be the saturation of $s[K]$. This is compact, since
any finite collection of open sets covering $s[K]$ also covers $K^*$.
Moreover $r[K^*]=K$, since $r^{-1}[K]$ is saturated and contains $s[K]$.

For two such sets $K,L$ we have
$$
r[K^*\cap L^*]=K\cap L.
$$
Indeed, the inclusion from left to right follows from the individual
equalities, and $s$ supplies the reverse inclusion. The intersection
on the left is compact by coherence, so its image is compact. $\blacksquare$
