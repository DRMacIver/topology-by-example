---
name: Removing a homotopically unstable point preserves the topology on path components
kind: general
concerns:
  properties: [metrizable, path-connected]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.zerothHomotopy
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$ and put $Y=X\setminus\{a\}$. Give the path
components of each space the quotient topology. Then the inclusion
$i:Y\to X$ induces a homeomorphism $\pi_0(Y)\to\pi_0(X)$.

## Proof

Let $g:X\to Y$ be the last map of a deformation witnessing instability.
Each $x\in X$ is joined to $i(g(x))$ in $X$. Each $y\in Y$ is joined
to $g(i(y))$ in $Y$ as well. Indeed, the inclusion is
[injective on path components](unstable-point-homotopy-groups.md).
Thus $g$ induces the inverse map on path components. Both induced
maps are continuous by the definition of the quotient topology.
$\blacksquare$
