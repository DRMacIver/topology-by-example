---
name: Closed-point wedge sum
arity: 2
lean: TopologyByExample.ClosedPointWedge {arg1} {arg2}
exchange: "TopologyByExample.ClosedPointWedge.nonempty_homeomorph_exchange"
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

When both summands have closed points, $X \vee Y$ preserves and reflects the
properties
[T₀](../theorems/wedge-t0.md),
[T₁](../theorems/wedge-t1.md),
[Hausdorff](../theorems/wedge-t2.md),
[Urysohn](../theorems/wedge-urysohn.md),
[functionally Hausdorff](../theorems/wedge-functionally-hausdorff.md),
[regular](../theorems/wedge-regular.md),
[completely regular](../theorems/wedge-completely-regular.md),
[normal](../theorems/wedge-normal.md),
[completely normal](../theorems/wedge-completely-normal.md)
and [perfectly normal](../theorems/wedge-perfectly-normal.md), as well as
[connectedness](../theorems/wedge-connected.md),
[path connectedness](../theorems/wedge-path-connected.md),
[injective path connectedness](../theorems/wedge-injectively-path-connected.md),
[local connectedness](../theorems/wedge-locally-connected.md),
[local path connectedness](../theorems/wedge-locally-path-connected.md),
[local injective path connectedness](../theorems/wedge-locally-injectively-path-connected.md),
[ultraconnectedness](../theorems/wedge-ultraconnected.md),
[strong connectedness](../theorems/wedge-strongly-connected.md),
[total path disconnectedness](../theorems/wedge-totally-path-disconnected.md),
[total disconnectedness](../theorems/wedge-totally-disconnected.md),
[total separation](../theorems/wedge-totally-separated.md),
[zero-dimensionality](../theorems/wedge-zero-dimensional.md),
[scatteredness](../theorems/wedge-scattered.md),
[discreteness](../theorems/wedge-discrete.md),
[metrizability](../theorems/wedge-metrizable.md),
[complete metrizability](../theorems/wedge-completely-metrizable.md),
[pseudocompactness](../theorems/wedge-pseudocompact.md),
[metacompactness](../theorems/wedge-metacompact.md),
[countable paracompactness](../theorems/wedge-countably-paracompact.md),
[having a σ-locally finite base](../theorems/wedge-sigma-locally-finite-base.md), and
[countable metacompactness](../theorems/wedge-countably-metacompact.md). It
preserves [semiregularity](../theorems/wedge-semiregular.md), and a Hausdorff summand of a semiregular
wedge [is semiregular](../theorems/wedge-semiregular-reflects.md).

If both summands have at least two points, the wedge is never
[hyperconnected](../properties/hyperconnected.md). When both summands are
connected and admit closed dispersion points (for instance, when each is either
[T₁](../properties/t1.md) or [ultraconnected](../properties/ultraconnected.md)
with a [dispersion point](../properties/has-dispersion-point.md)), the glued
point is a dispersion point of $X \vee Y$; otherwise, if one connected summand
has no dispersion point and the other is connected with at least two points, the
wedge is not [biconnected](../properties/biconnected.md).
