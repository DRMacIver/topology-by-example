---
value: false
status: lean
lean: TopologyByExample.NestedAngles.not_locallyConnectedSpace
---
Let $W = \{(x, y) : y(x + 2) < 1\}$. As shown in the proof that
[$X$ is not path connected](path-connected.md), $X \cap W$ is a neighbourhood of the origin in $X$,
and every connected subset of $X \cap W$ lies on one horizontal line. Suppose that $V \subseteq X \cap W$
is a connected neighbourhood of the origin. Then all its points lie on the axis. But the points
$(0, 1/(n + 1))$ of the half-lines $H_n$ converge to the origin, so $V$ contains one of them, which
is not on the axis. So the origin has no neighbourhood base of connected sets, and $X$ is not
[locally connected](../../properties/locally-connected.md). $\blacksquare$
