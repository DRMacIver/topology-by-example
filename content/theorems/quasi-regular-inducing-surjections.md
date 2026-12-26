---
name: Quasi-regularity and inducing surjections
kind: general
concerns:
  properties: [quasi-regular]
status: lean
lean: TopologyByExample.QuasiRegularSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection such that the open sets of $X$ are exactly the
inverse images of the open sets of $Y$. Then $X$ is [quasi-regular](../properties/quasi-regular.md)
if and only if $Y$ is quasi-regular.

## Proof

*From $X$ to $Y$.* Pull a nonempty open set $U\subseteq Y$ back to $X$.
By quasi-regularity there is a nonempty open set $f^{-1}(V)$ with closure inside $f^{-1}(U)$,
where $V$ is open. The equality
$\overline{f^{-1}(V)}=f^{-1}(\overline V)$ follows since open neighbourhoods come
from the target and nonempty intersections pull back to nonempty intersections.
Thus $\overline V\subseteq U$ by surjectivity.

*From $Y$ to $X$.* Apply [preservation under dense inducing maps](quasi-regular-dense-subspaces.md). $\blacksquare$
