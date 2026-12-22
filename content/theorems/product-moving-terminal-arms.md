---
name: Marked closed points and cut points on one or two terminal arms
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, pseudonormal, extremally-disconnected,
    dim-at-most-one, ultraconnected, abelian-homeomorphism-group, torsion-homeomorphism-group,
    homeomorphism-fixed-point-property]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.product_arms
---
## Statement

Let $W=F\times R$ be a
[product with moving marked points](product-moving-marked-points.md).
Assume that $F$ has a marked closed point and $R$ has no closed
point. We can attach finite chains to $W$, obtaining an Artinian
T₀ space $E$ with a marked nonclosed isolated point and a marked
closed point.

* We may choose whether $E$ is
  [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
  If it is, no two distinct marked closed points share a generisation.
  Otherwise such a pair exists.
* If $W$ is connected, we may independently choose whether $E$ has
  a [cut point](../properties/has-cut-point.md). When there is one
  there is a marked one.
* Every closed point of $E$ is marked exactly when every closed
  point of $F$ is marked.
* The [shared invariants of chain attachments](artinian-chain-attachment-invariants.md)
  agree for $E$ and $W$. The space $E$ has dimension at most one
  exactly when $W$ does and $R$ is ultraconnected. It is neither
  extremally disconnected nor pseudonormal. Two points with a
  common generisation have disjoint closures, one countable and
  entirely marked.

The marking is proper and some homeomorphism preserving it moves
all marked points. Finiteness of the unmarked set agrees with that
in $W$. A homeomorphism of infinite order preserving the marking
in $W$ gives one in $E$. If the homeomorphisms preserving the
marking in $W$ commute with one another and fix every unmarked
point, the same holds in $E$.

## Proof

Let $b$ be the least point of $R$. For each closed point $c$ of $F$
use the attachment point $(c,b)$. This point is marked exactly
when $c$ is marked. Copy its marking to all points of the new arms
at that point.

For collectionwise Hausdorffness use a single
[terminal arm](artinian-product-closed-cut-points.md) of three
points. Otherwise start with four points on each arm, the first
two specialising to the attachment point. Attach a second arm of
three points at the penultimate point of the first arm.
The [two tips](artinian-two-stage-chain-cuts.md) are now closed
and share a generisation, the first point of the second arm.
They are both marked over any marked $c$. In either construction
the tips constitute all closed points.

In the three-point arm let just the first point, or the first two
points, specialise to the attachment point of that arm. A single
link makes the first point a cut in the connected case. Its removal
separates the rest of that arm from the old space. Two links prevent
cuts, by the [single-arm](chain-attachment-closed-ends.md) and
[two-arm](artinian-two-stage-chain-cuts.md) tests. The first point
of each arm is isolated and nonclosed. Its specialisations include
both the closed tip of the arm and its attachment point. The latter
has closure disjoint from the tip. Taking a marked arm therefore
gives the stated obstruction to pseudonormality.

The single-arm construction gives the dimension test for the first
attachment. The second preserves this dimension bound since the
closures of its attachment points are pairwise disjoint chains.
Extremal disconnectedness would force the attachment points to
be isolated. In the single-arm case this would make $F$ discrete,
but it has a nonclosed point. In the two-arm case each second
attachment point has a strict predecessor.

At each stage every homeomorphism restricts to the previous space
and each homeomorphism of that space extends uniquely by permuting
the arms as it permutes their attachment points. Thus the shared
invariants apply at both stages. The same description shows that
the marking is preserved exactly when it was preserved previously,
and a new point is fixed exactly when its attachment point is fixed.
Only finitely many new points have been added.
