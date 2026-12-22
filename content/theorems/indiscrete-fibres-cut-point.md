---
name: Cut points in spaces with indiscrete fibres
kind: general
concerns: {properties: [has-cut-point, connected]}
status: lean
lean: TopologyByExample.IndiscreteFibres.cut_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md).
Then $Y$ has a [cut point](../properties/has-cut-point.md) if and
only if some cut point of $X$ has a singleton fibre.

## Proof

Any subspace of $Y$ is connected exactly when its image in $X$ is
connected, since a separation pulls back to a separation and every
relatively open set is a union of whole fibres of the restricted map.

In particular, for $Y$ to have a cut point, $X$ must be connected.
Removing a point of a nonsingleton fibre leaves the image unchanged
and cannot disconnect $Y$. Removing a singleton fibre removes precisely
its image point from $X$, proving the equivalence. $\blacksquare$
