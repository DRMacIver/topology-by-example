---
name: Removing isolated points from a set of moving marks
kind: general
concerns:
  properties: [artinian, t0, connected, finite, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, pseudonormal, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.hide
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md). Let $P$ be a proper subset such that
some nonidentity homeomorphism preserves $P$ and moves all its members,
as in the [construction with moving marks](infinite-moving-marked-indiscrete-fibres.md).
Assume that if $P$ contains a [cut point](../properties/has-cut-point.md)
then the cut points of $X$ are precisely its closed points.

Remove all [isolated points](../properties/has-isolated-point.md)
from $P$. The resulting marks still admit such a homeomorphism. The
marked closed points are unchanged, as is the existence of a marked
cut point. The unmarked set remains finite if it was finite.

Suppose two points with a common generisation have disjoint
closures, one countable and entirely marked. This obstruction to
[pseudonormality](indiscrete-fibres-pseudonormal.md) persists.

## Proof

Every homeomorphism preserves the set of isolated points.
[Only finitely many points are isolated](infinite-marked-indiscrete-fibres.md).
None is closed, by connectedness. This proves the assertions about
the motion, the unmarked set and the closed points. If there is a
marked cut point, it too is closed by hypothesis and so remains marked.

Let $x$ specialise to $y$ and $z$, whose closures are disjoint.
If an isolated point $a$ lies in the closure of $y$, every open
neighbourhood of $a$ contains both $y$ and $x$. Taking the singleton
gives $a=y=x$. But then $z$ belongs to both closures. Thus the
closure of $y$ loses no marks. $\blacksquare$
