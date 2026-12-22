---
name: Removing closed points from a set of moving marks
kind: general
concerns:
  properties: [artinian, connected, finite, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.erase
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
space with a closed point. Suppose $P$ is a proper subset of $X$
as in the [construction with moving marks](infinite-moving-marked-indiscrete-fibres.md).
Thus a nonidentity homeomorphism preserves $P$ and moves all its
members, and $X$ has a nonclosed isolated point which can be chosen
in $P$ if any isolated point belongs to $P$.
Suppose $P$ contains no [cut point](../properties/has-cut-point.md).

Remove every closed point from $P$. The same homeomorphism still
preserves the marks and moves every marked point. No marked cut
point arises, and the set of marked isolated points is unchanged.
One may also remove all isolated points. In either case the unmarked
set is finite if and only if it was finite originally.

## Proof

No isolated point is closed by connectedness. Every homeomorphism
preserves both the isolated points and the closed points. The two
deletions therefore preserve the required action. They change the
unmarked set by only finitely many points because the
[isolated and closed points](infinite-marked-indiscrete-fibres.md)
form a finite set. $\blacksquare$
