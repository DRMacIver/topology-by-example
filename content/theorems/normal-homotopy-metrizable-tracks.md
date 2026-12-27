---
name: Homotopies moving in a compact metrizable subset
kind: general
concerns: {properties: [normal, t1, compact, metrizable, countably-paracompact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_metrizable_compact_tracks
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$
and $Y$ a [countably paracompact](../properties/countably-paracompact.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Put $I=[0,1]$ and let
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
be continuous. Suppose a single [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) set $K\subseteq Y$
contains the image of every nonconstant path $t\mapsto f(a,t)$ for
$a\in A$. Then $f$ extends continuously to $X\times I$.

## Proof

As in the [paracompact case](normal-homotopy-compact-tracks.md),
$p(x,t)=(f(x,0),f(x,t))$ takes values in $D=\Delta_Y\cup(K\times K)$,
whose first projection $r:D\to Y$ is proper. Write $q:D\to Y$ for
the second projection.

Embed $K$ into the Hilbert cube $I^{\mathbb N}$. Since $K$ is closed
in $Y$, extend the embedding coordinatewise by Tietze's theorem to
$u:Y\to I^{\mathbb N}$. Then $u\circ q$ separates points in each
fibre of $r$. Over $Y\setminus K$ the fibres are singletons, and
over $K$ the second coordinates belong to $K$.

Countable paracompactness and normality of $Y$ give normality of
$Y\times I^{\mathbb N}$ since the cube is compact metrizable.
Now $r\circ p$ extends by $(x,t)\mapsto f(x,0)$, so the
[compact fibre criterion](normal-homotopy-proper-coordinates.md)
extends $q\circ p=f$. $\blacksquare$
