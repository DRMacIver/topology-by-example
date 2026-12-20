---
name: 'The closure of the powers of a minimal homeomorphism acts freely'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.free_hull
concerns:
  properties: [compact, metrizable, compact-open-homeo-group]
---
## Statement

Let $T$ be a homeomorphism of a [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space $X$ with every
two-sided orbit dense. Take the closure $G$ of the integer powers
in the homeomorphism group with compact-open convergence of both
map and inverse. Then no element of $G$ except the identity fixes
any point of $X$.

## Proof

Every element $h$ of the closure commutes with $T$, since the
identity $hT=Th$ is closed by continuity of composition. If
$hx=x$, then $hT^nx=T^nx$ for each integer $n$. The fixed set
of $h$ is closed and contains a dense orbit, hence is all of $X$. $\blacksquare$
