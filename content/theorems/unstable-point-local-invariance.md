---
name: Homotopical instability is a local topological property
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_of_local_homeomorph
---
## Statement

Let $a\in X$ and $b\in Y$ be points of metric spaces. Suppose there
is a homeomorphism between neighbourhoods of $a$ and $b$ carrying
$a$ to $b$. Then $a$ is
[homotopically unstable](unstable-point-localization.md) in $X$
if and only if $b$ is homotopically unstable in $Y$.

## Proof

Call a deformation *supported in* $U$ if it fixes every point
outside $U$ and carries $U$ into itself throughout. Homotopical
instability means precisely that in each neighbourhood $U$ of
the point there is a supported deformation of the identity whose
last map misses that point. Indeed, take a ball of radius $r$ with
its double inside $U$ and [localize](unstable-point-localization.md)
a deformation of displacement less than $r$ to the ball. Conversely,
support in a ball of radius $\varepsilon/2$ bounds the displacement
by $\varepsilon$.

This condition is unchanged on passing to a neighbourhood $V$ of
the point. One direction follows by restricting a deformation
supported in a smaller neighbourhood. For the other, choose a closed
neighbourhood $K$ inside $U\cap\operatorname{int} V$. On $V$ take
a deformation supported in $K$ and extend it by the identity.
The two formulas agree on the overlap of $\operatorname{int} V$
and the complement of $K$, so the extension is continuous.

Finally a homeomorphism transports supported deformations by
conjugation and preserves the times at which they miss the
distinguished point. $\blacksquare$
