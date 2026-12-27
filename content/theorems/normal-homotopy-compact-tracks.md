---
name: Homotopies moving in a compact subset of a paracompact target
kind: general
concerns: {properties: [normal, t1, compact, paracompact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_compact_tracks
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$
and $Y$ a [paracompact](../properties/paracompact.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Put $I=[0,1]$ and let
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
be continuous. Suppose a single [compact](../properties/compact.md)
set $K\subseteq Y$ contains the image of every nonconstant path
$t\mapsto f(a,t)$ for $a\in A$. Then $f$ extends continuously to
$X\times I$.

## Proof

For every $(x,t)$ in the domain of $f$ the pair
$(f(x,0),f(x,t))$ belongs to $D=\Delta_Y\cup(K\times K)$.
The first projection $D\to Y$ is closed, since it maps each closed
set to the union of a closed set from the diagonal and a compact
set from the square. Each fibre is a singleton or a copy of $K$,
so the [proper relation criterion](normal-homotopy-proper-relation.md)
applies. $\blacksquare$
