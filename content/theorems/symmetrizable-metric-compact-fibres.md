---
name: Symmetrizability of quotients with compact fibres
kind: general
concerns:
  properties: [metrizable, symmetrizable, compact, cw-complex]
status: lean
lean: TopologyByExample.Develop.Symmetrizable.of_compact_fibres
---
## Statement

A quotient of a [metrizable](../properties/metrizable.md) space by
a quotient map with compact fibres is
[symmetrizable](../properties/symmetrizable.md).

## Proof

For the quotient map $q:X\to Y$, put
$$
d'(y,z)=\min\{d(u,v):q(u)=y,\ q(v)=z\},
$$
where $d$ is a compatible metric. This minimum exists by compactness
and is positive for distinct fibres. If $U$ is open in $Y$, then
$q^{-1}(U)$ contains a uniform thickening of each fibre it contains,
by compactness. Hence each $y\in U$ has a $d'$-ball in $U$.
Conversely, such a ball gives a $d$-ball inside $q^{-1}(U)$ at every
point of the fibre. The quotient topology therefore has exactly the
open sets detected by $d'$. $\blacksquare$
