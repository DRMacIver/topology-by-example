---
name: Cut points over a quotient whose cut points are its closed points
kind: general
concerns: {properties: [connected, has-cut-point, has-closed-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.closed_cut_iff
---
## Statement

Suppose the Kolmogorov quotient of $Y$ is homeomorphic to a
[connected](../properties/connected.md) space $X$ whose cut
points are precisely its closed points. Then $Y$ has a
[cut point](../properties/has-cut-point.md) exactly when it has
a [closed point](../properties/has-closed-point.md).

## Proof

Regard $Y$ as a space with [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over $X$. A cut point of $Y$ must be alone in its fibre, since
otherwise deleting it leaves a space still projecting onto the
connected quotient with the induced topology. For a singleton
fibre, deleting its point leaves the topology induced by the
punctured quotient. Hence a cut point is exactly a singleton
over a cut point. Likewise, a closed point is exactly a singleton
over a closed point. $\blacksquare$
