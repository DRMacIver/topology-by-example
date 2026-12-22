---
name: An isolated cut point beside each closed point
kind: general
concerns: {properties: [artinian, connected, finite, t0, has-closed-point, has-isolated-point, has-cut-point, extremally-disconnected, collectionwise-hausdorff, dim-at-most-one]}
status: lean
lean: TopologyByExample.ChainAttachment.isolated_spurs
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) with a [closed point](../properties/has-closed-point.md).
There is an Artinian T₀ space $E$ with the same cardinality and the
same [chain attachment invariants](artinian-chain-attachment-invariants.md)
as $X$. In particular the two spaces are homotopy equivalent and
have isomorphic homeomorphism groups.

The space $E$ has an [isolated](../properties/has-isolated-point.md)
nonclosed [cut point](../properties/has-cut-point.md). It has closed
points, all of them [controlled](commuting-marked-indiscrete-fibres.md).
It is neither [extremally disconnected](../properties/extremally-disconnected.md)
nor [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
It has [dimension at most one](../properties/dim-at-most-one.md)
exactly when $X$ does.
If $X$ fails collectionwise Hausdorffness, $E$ has a
[closed triple](closed-triple-embedding.md).

## Proof

Write $x\le y$ for $y\in\overline{\{x\}}$. At each closed point $x$
[attach a chain](artinian-chain-attachments.md)
$q_0<q_1<\cdots<q_n$ with $q_0<x$ as its only comparison with $X$.
Here $n\ge 2$ is the same for every chain. Choose $n+2$ different
from the sizes of the closures of all isolated points in $X$.
There are [only finitely many](infinite-marked-indiscrete-fibres.md)
such points.

The first points $q_0$ are exactly the isolated points whose closures
have size $n+2$. Indeed $X$ is closed and any old point that is
isolated in $E$ was already isolated in $X$. In the closure of each
$q_0$, the closed point $x$ is distinguished from $q_n$ by the lack
of an intermediate point between $q_0$ and $x$. This identifies
the whole new chain intrinsically. The old space is therefore
invariant, so the [action on the chains](chain-attachment-actions.md)
gives the shared invariants. A homeomorphism fixing $q_1$ fixes both
$x$ and $q_n$. Since $q_1$ is neither isolated nor closed, this gives
the asserted control.

Deleting $q_0$ separates the rest of its chain from the remainder
of the space. Every neighbourhood of either $x$ or $q_n$ contains
$q_0$, so the two distinct closed points cannot be separated. The
failure of collectionwise Hausdorffness in $X$ would give at least
two closed points there, by the
[closed pair criterion](indiscrete-fibres-collectionwise-hausdorff.md)
applied to the identity map. Another such point besides $x$ gives
the third member of the triple. The
closure of $\{q_0\}$ cannot be open, since its intersection with $X$
is $\{x\}$ and $X$ is connected and nontrivial. Finally the marked
points in $X$ have disjoint singleton closures, so the
[dimension test](chain-attachment-dimension.md) applies. $\blacksquare$
