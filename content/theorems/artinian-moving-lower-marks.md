---
name: Moving lower and upper points of an Artinian ordered sum
kind: general
concerns:
  properties: [artinian, t0, has-isolated-point, has-closed-point, has-cut-point,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.lower_motion
---
## Statement

Let $Z,T$ be nonempty [Artinian](../properties/artinian.md)
spaces with abelian homeomorphism groups, with $Z$ [T₀](../properties/t0.md).
Choose homeomorphisms $f$ of $Z$ and $g$ of $T$ whose fixed points
are fixed by every homeomorphism of their respective spaces. Suppose
$g$ fixes every closed point of $T$ and that the combined action on
the [ordered sum](artinian-ordinal-sum-properties.md) $Z+T$ fixes
some point and moves some point.

Mark all points moved by this action. The following properties of
the marking allow the
[indiscrete fibre construction](infinite-moving-marked-indiscrete-fibres.md)
when $T$ is also T₀ and the sum is infinite.

* There is a marked isolated point exactly when $f$ moves some isolated
  point of $Z$. There is always a nonclosed isolated point, which
  can be chosen marked if any isolated point is marked.
* No closed point or cut point is marked. Every closed point is
  marked exactly when $T$ has none.
* All homeomorphisms preserve the marks, commute with one another
  and fix each unmarked point. In particular any homeomorphism of
  infinite order preserves the marks.
* The unmarked set is finite exactly when $f$ and $g$ each have
  finitely many fixed points.

## Proof

Each point of $Z$ specialises to every point of $T$. Hence the
isolated points are exactly those of $Z$ and none is closed.
They exist since a minimal nonempty open set in an Artinian T₀
space is a singleton. The closed points are exactly those of
$T$, which are fixed by hypothesis.

[A cut point is closed or isolated](has-cut-point-not-has-closed-point-implies-has-isolated-point.md).
Deleting a moved lower point leaves another lower point, its image,
and every upper point. The remaining space is connected since each
remaining lower point forms a connected pair with each upper point.

The [direct product action](artinian-ordinal-sum-actions.md)
gives commutativity. The assertions about the unmarked points follow
from the [fixed set of the combined homeomorphism](ordinal-sum-invariant-fixed-points.md).
$\blacksquare$
