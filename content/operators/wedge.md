---
name: Closed-point wedge sum
arity: 2
lean: TopologyByExample.ClosedPointWedge {arg1} {arg2}
notation: '{arg1} \vee {arg2}'
phrase: "the closed-point wedge sum of {arg1} and {arg2}"
---
## Definition

Let $X$ and $Y$ be topological spaces that each
[have a closed point](../properties/has-closed-point.md). Choose a canonical
closed basepoint $x_0 \in X$ and a canonical closed basepoint $y_0 \in Y$,
selecting a closed [dispersion point](../properties/has-dispersion-point.md)
whenever a summand admits one. The **closed-point wedge sum** $X \vee Y$ is the
quotient of the disjoint sum $X \sqcup Y$ obtained by identifying $x_0$ with
$y_0$ to a single glued point $g$, equipped with the quotient topology: a subset
$U \subseteq X \vee Y$ is open if and only if its preimages in $X$ and in $Y$
are both open. (If either summand lacks a closed point, the construction
defaults to a one-point space.)

Because $\{x_0\}$ is closed in $X$ and $\{y_0\}$ is closed in $Y$, both
canonical inclusions $X \hookrightarrow X \vee Y$ and $Y \hookrightarrow X \vee Y$
are closed embeddings meeting at the closed singleton $\{g\}$, and both
complements $X \setminus \{x_0\}$ and $Y \setminus \{y_0\}$ sit inside
$X \vee Y$ as disjoint open subspaces.

## Notes

When both summands have closed points, $X \vee Y$ preserves and reflects every
separation property from [T₀](../properties/t0.md) through
[perfectly normal](../properties/perfectly-normal.md), as well as
[connectedness](../properties/connected.md),
[path connectedness](../properties/path-connected.md),
[injective path connectedness](../properties/injectively-path-connected.md),
[local connectedness](../properties/locally-connected.md),
[local path connectedness](../properties/locally-path-connected.md),
[local injective path connectedness](../properties/locally-injectively-path-connected.md),
[ultraconnectedness](../properties/ultraconnected.md),
[strong connectedness](../properties/strongly-connected.md),
[total path disconnectedness](../properties/totally-path-disconnected.md),
[total disconnectedness](../properties/totally-disconnected.md),
[total separation](../properties/totally-separated.md),
[zero-dimensionality](../properties/zero-dimensional.md),
[scatteredness](../properties/scattered.md),
[discreteness](../properties/discrete.md),
[metrizability](../properties/metrizable.md),
[complete metrizability](../properties/completely-metrizable.md),
[pseudocompactness](../theorems/wedge-pseudocompact.md),
[metacompactness](../theorems/wedge-metacompact.md),
[countable paracompactness](../theorems/wedge-countably-paracompact.md),
[having a σ-locally finite base](../theorems/wedge-sigma-locally-finite-base.md), and
[countable metacompactness](../properties/countably-metacompact.md).

If both summands have at least two points, the wedge is never
[hyperconnected](../properties/hyperconnected.md). When both summands are
connected and admit closed dispersion points (for instance, when each is either
[T₁](../properties/t1.md) or [ultraconnected](../properties/ultraconnected.md)
with a [dispersion point](../properties/has-dispersion-point.md)), the glued
point is a dispersion point of $X \vee Y$; otherwise, if one connected summand
has no dispersion point and the other is connected with at least two points, the
wedge is not [biconnected](../properties/biconnected.md).
