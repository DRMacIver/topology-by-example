---
name: Closed cuts with no isolated marks
kind: general
concerns: {properties: [artinian, t0, connected, finite, has-closed-point, has-cut-point, has-isolated-point, collectionwise-hausdorff, extremally-disconnected, normal, pseudonormal, dim-at-most-one, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.closed_cuts
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space that is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has no [cut point](../properties/has-cut-point.md).
Let $P$ be a set of [moving marks](infinite-moving-marked-indiscrete-fibres.md)
containing a closed point.

[Add one predecessor](chain-attachment-closed-predecessors.md) below
each closed point to obtain $E$. The closed points of $E$ are exactly
its cut points. There is a set of moving marks on $E$ retaining the
same marked closed points, now cuts, and containing no isolated point.
It omits only finitely many points exactly when $P$ does. If two points
with a common generisation have disjoint closures in $X$, one countable
and wholly marked, such a pair exists in $E$ too.

The space $E$ is collectionwise Hausdorff and fails extremal
disconnectedness. It has the
[shared invariants of chain attachments](artinian-chain-attachment-invariants.md)
and agrees with $X$ on normality, pseudonormality and dimension at most one.

## Proof

Every isolated $x\in X$ has a strict specialisation since $\{x\}$
is not clopen. Suppose every strict specialisation is closed.
There can be only one, say $y$, since different closed points
with a common generisation cannot have disjoint neighbourhoods.
Then $\overline{\{x\}}=\{x,y\}$ and $x$ is isolated and closed
in $X\setminus\{y\}$. This makes $y$ a cut point, a contradiction.

Thus each old isolated point has a strict nonclosed specialisation,
distinguishing it from the new predecessors. By the
[predecessor theorem](chain-attachment-closed-predecessors.md)
the old subspace is invariant and the indicated agreement holds.
The new predecessors are isolated, but the closure of each fails
to be open since its trace on $X$ is a closed singleton. Deleting
a closed point separates its predecessor from the rest. Deleting
any other point leaves a connected part of $X$, with each remaining
predecessor joined to its neighbour.

Give each predecessor the mark of its closed neighbour.
The original motion extends by carrying predecessors along with
their neighbours. It moves every marked point. Old points have
unchanged closures since $X$ is closed in $E$. Now
[remove all isolated marks](moving-unmark-isolated-points.md).
This keeps all marked cuts, preserves the stated obstruction to
pseudonormality and adds only finitely many omissions. $\blacksquare$
