---
name: Choosing a countable dispersion set by testing pairs of open sets
kind: general
concerns: {properties: [t2, second-countable, locally-path-connected, arc-connected, has-countable-dispersion-set], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteTheory.hasCountableDispersionSet_of_noSimpleClosedCurve
---
## Statement

Let $X$ be [second countable](../properties/second-countable.md),
[Hausdorff](../properties/t2.md),
[locally path connected](../properties/locally-path-connected.md)
and [arc connected](../properties/arc-connected.md).
If $X$ contains no [circle](../spaces/circle/index.md), it has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Fix a countable base. For each pair of basic open sets for which some
point belongs to every connected set meeting both, choose one such point.
Let $D$ consist of all the points chosen.

Suppose $S$ is connected and contains distinct points $x,y$. Choose
disjoint connected open neighbourhoods $U,V$ of $x,y$ respectively.
An arc joining $x,y$ must contain a point $z$ outside $U\cup V$.
Every connected set meeting both $U,V$ contains $z$, since its union
with $U\cup V$ is connected and [contains the arc](no-circle-connected-sets-contain-arcs.md).
Thus basic neighbourhoods of $x,y$ inside $U,V$ form a pair for which
a choice was made. That chosen point belongs to $S$. Hence
$X\setminus D$ is totally disconnected. $\blacksquare$
