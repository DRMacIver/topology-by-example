---
name: 'Countable compactness of compact closures via closed specialisations'
kind: general
concerns:
  properties: [collectionwise-hausdorff, has-closed-point, countably-compact, compact]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.isCountablyCompact_closure_of_wayBelow
---
## Statement

In a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space $X$ suppose every point specialises to a
[closed point](../properties/has-closed-point.md).
If every open cover of $X$ has a finite subfamily covering $A$, then
$\overline A$ is [countably compact](../properties/countably-compact.md).
In particular this holds when $A$ is [compact](../properties/compact.md).

## Proof

Let $D$ be a closed discrete subset of $\overline A$, hence also
closed and discrete in $X$. For each $x\in X$ choose a closed
specialisation $p$. Expanding $D\cup\{p\}$ to pairwise disjoint open
neighbourhoods gives an open neighbourhood of $p$ containing $x$
whose closure misses $D\setminus\{p\}$. Finitely many of these
neighbourhoods cover $A$, so their closures cover $\overline A$.
Thus $D$ is finite.

If a countable open cover of $\overline A$ had no finite subcover,
choose a closed point outside each successive finite initial union.
Such a point exists since the remaining set is nonempty and closed
in $X$. Their range is infinite, yet each cover member meets it in
only finitely many closed points. Thus the range is closed and
discrete in $\overline A$, a contradiction. $\blacksquare$
