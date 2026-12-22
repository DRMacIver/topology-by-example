---
value: true
status: lean
lean: TopologyByExample.SmallAntipodal.stronglyConnected
---
Every open neighbourhood $W$ of $p$ is dense. Its complement meets
$X$ in a countable set, which has empty interior in the
[Baire](../antipodal-sequences/baire.md) Hausdorff space $X$.
Indeed $X$ has no isolated points, since each orbit has two elements
and the punctured product has no nonempty finite open set.

For a point $a_u$ outside $W$, some countable closed discrete set
belongs to $u$, by the [subbasis at $p$](index.md). A basic
neighbourhood of $a_u$ contains the difference of a nonempty open
subset of $X$ and a countable set. To see this, intersect the open
parts of its positive tests $U\cup\widehat A$ and remove the countable
sets from its other tests. The open intersection belongs to $u$.
It therefore meets $W$ even after these removals.

If a continuous real function took different values at $p$ and at
another point, disjoint open intervals around those values would
have disjoint nonempty open preimages, contradicting density. $\blacksquare$
