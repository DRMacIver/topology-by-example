---
name: Two closed points with a common generalisation and prescribed cut points
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-closed-point, has-isolated-point,
    has-cut-point, ultraconnected, collectionwise-hausdorff, normal, pseudonormal,
    extremally-disconnected, dim-at-most-one, coherent, compact, countably-compact,
    lindelof, locally-countable, locally-finite, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, fixed-point-property, contractible, pointed-contractions]
status: lean
lean: TopologyByExample.ForkArms.properties
---
## Statement

Let $W=F\times Y$, where $F$ is a nonempty connected finite T₀
space and $Y$ is an infinite [ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) T₀ space without closed points.
Suppose that every minimum of $Y$ starts an
[initial chain of length $|F|+2$](product-parallel-initial-chains.md).

Mark every $(c,b)$ with $c$ closed in $F$ and $b$ isolated in $Y$.
Make the [two-stage chain attachment](artinian-two-stage-chain-attachments.md)
at these marks, with $m=0$ or $1$.

The extension $E$ is a connected Artinian T₀ space of cardinality
$|W|$, agreeing with $W$ on the
[shared invariants of chain attachments](artinian-chain-attachment-invariants.md).
For each $d\ge 1$, $E$ has [covering dimension](../properties/dim-at-most-one.md)
at most $d$ precisely when $W$ does.

* The space $E$ has closed points and fails to be
  [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
  [pseudonormal](../properties/pseudonormal.md),
  [normal](../properties/normal.md) or
  [extremally disconnected](../properties/extremally-disconnected.md).
* It has cut points exactly for $m=0$, all isolated and nonclosed.
  Every point is [controlled](commuting-marked-indiscrete-fibres.md).

## Proof

The product is [Artinian](product-artinian.md), connected and T₀.
It has no closed point since $Y$ has none. For nontrivial $F$ it
[has no cut point](product-has-cut-point-subsingleton-factor.md).
For singleton $F$ use [ultraconnectedness](ultraconnected-has-cut-point-implies-has-closed-point.md).

The marks form a nonempty finite antichain. Indeed, $F$ has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md),
and the isolated points of $Y$ are its minimal points, a nonempty
finite set by the [well-quasi-order property](artinian-well-quasi-order.md).
Each homeomorphism [permutes vertical lines](product-parallel-initial-chains.md),
inducing a homeomorphism of $F$ by restriction to a horizontal section
and projection. It acts between the corresponding lines by
homeomorphisms of $Y$, so it preserves the marks.
The two-stage construction and its [cut point test](artinian-two-stage-chain-cuts.md)
apply.

The first attachment preserves all positive dimension bounds by
the [vertical line argument](artinian-attachments-vertical-dimension.md).
For the second, each marked closure consists of $q_{i,2}$ and
$q_{i,3}$. These closures are pairwise disjoint and ultraconnected,
so the [chain dimension theorem](chain-attachment-dimension.md) applies.

Two closed tips belonging to the same original mark have no disjoint
neighbourhoods since both specialise from $r_{i,0}$. The pair forms a
closed discrete set, excluding collectionwise Hausdorffness. The
two singletons also rule out pseudonormality and normality. The
isolated points $q_{i,0}$ and $r_{i,0}$ have intersecting closures
at $q_{i,2}$. Neither closure can be open, since it would then
contain the other isolated point.

For control, each isolated point $b$ of $Y$ is the unique minimal
point below the last point of its initial chain. That last point
is neither isolated nor closed, so it controls $b$. Every other
point of $Y$ controls itself. As homeomorphisms permute the vertical
lines, a point controlling $y$ also gives one controlling $(x,y)$
by taking the same first coordinate $x$. These controlling points
remain neither isolated nor closed after attachment, by restriction
to the product. Each new point has the stabiliser of the original
mark and is therefore controlled as well.
