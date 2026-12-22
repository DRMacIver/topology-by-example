---
name: Moving an isolated cut while omitting every closed point
kind: general
concerns:
  properties: [artinian, t0, connected, finite, has-closed-point, has-isolated-point,
    has-cut-point, collectionwise-hausdorff, extremally-disconnected, dim-at-most-one,
    homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.spurs
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space. Suppose a proper subset $P$
admits a nonidentity homeomorphism preserving $P$ and moving all
its members, as in the [construction with moving marks](infinite-moving-marked-indiscrete-fibres.md).
Assume some closed point belongs to $P$.

There is an Artinian T₀ space $E$ agreeing with $X$ on the
[chain attachment invariants](artinian-chain-attachment-invariants.md)
and on dimension at most one. It has closed points and fails both
collectionwise Hausdorffness and extremal disconnectedness.
It has a set of moving marks containing an isolated
[cut point](../properties/has-cut-point.md) but no closed points.
The unmarked set is finite exactly when $X\setminus P$ is finite.

## Proof

Attach [a chain beside each closed point](artinian-isolated-cut-beside-closed-point.md),
meeting the old part only through a comparison of its first point
with the corresponding closed point. This gives the stated invariants
and separation tests. Mark the original points of $P$ and every
new point on a chain attached at a member of $P$.
The given homeomorphism extends by permuting the attached chains
in order, so moves every marked point.

Erase all closed marks. The homeomorphism still acts as required,
and only finitely many points have been added or erased.
The first point on a chain at an originally marked closed point
is isolated and remains marked. Removing it separates the rest
of the chain from the original space. $\blacksquare$
