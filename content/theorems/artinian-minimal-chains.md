---
name: Long initial chains at all minimal points of an Artinian space
kind: general
concerns:
  properties: [artinian, t0, finite, ultraconnected, has-isolated-point, has-closed-point,
    has-cut-point, compact, countably-compact, lindelof, coherent, locally-finite,
    locally-countable, nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MinChains.properties
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) [ultraconnected](../properties/ultraconnected.md)
space without [closed points](../properties/has-closed-point.md).
Write $x\le y$ if $y\in\overline{\{x\}}$.
For $k\ge 0$, [attach a chain](artinian-chain-attachments.md)
of $k+1$ new points below each minimal point, retaining the latter
as the last point of a chain of length $k+2$.

The extension $E$ is Artinian, T₀, connected and ultraconnected.
It has the cardinality of $X$ and the same
[invariants under chain attachments](artinian-chain-attachment-invariants.md).
At each minimal point $b$ of $E$ there is a chain
$$
 b=b_0<b_1<\cdots<b_{k+1}
$$
such that the points below or equal to $b_{k+1}$ are exactly these
points, and every point above $b$ outside the chain lies above its
last point.

The space $E$ has neither closed points nor
[cut points](../properties/has-cut-point.md). It has a nonempty
countable closed set if and only if $X$ does. Every point of $E$ is
[controlled](commuting-marked-indiscrete-fibres.md). If the
homeomorphism group of $X$ acts freely, so does that of $E$.

## Proof

The minimal points are the isolated points, since $X$ is
[Alexandrov](artinian-implies-alexandrov.md). Each point lies
above a minimal point, by the [well-quasi-order property](artinian-well-quasi-order.md).
There are only finitely many minimal points since they form an
antichain. Thus only finitely many points are added. The new
minimal points are the first points of the added chains, and
the comparisons in the statement follow from the attachment order.

*Invariance of the original space.* Each original point has at least
$k+2$ points below or equal to it, counting itself and all the
points added below a suitable minimum. Each new point has at most
$k+1$. Hence every homeomorphism preserves $X$. Conversely every
homeomorphism of $X$ permutes the minimal points, so the
[chain attachment theorem](artinian-chain-attachment-invariants.md)
applies. Each new point moves with the minimum above its chain.
Consequently its stabiliser corresponds to that of this minimum,
proving the assertion about free actions.

*Closed sets and cut points.* Every point specialises to its
projection in $X$, obtained by collapsing each chain to its mark.
A common specialisation of two projections therefore serves for
the two original arguments, proving ultraconnectedness. Every
nonempty closed subset meets $X$, and $X$ itself is closed.
This proves the assertion on countable closed sets and excludes
closed points. Hence there is
[no cut point](ultraconnected-has-cut-point-implies-has-closed-point.md).
Every point of $X$ is now neither isolated nor closed, and fixing
the projection of a point fixes the point itself. This gives the
control assertion.
