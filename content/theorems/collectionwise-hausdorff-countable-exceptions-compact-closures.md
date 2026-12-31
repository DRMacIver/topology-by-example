---
name: 'Compact closures from countably many exceptions to trivial specialisation'
kind: general
concerns:
  properties: [collectionwise-hausdorff, has-closed-point, compact, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.compact_closure_of_exceptions
---
## Statement

In a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space suppose each point specialises to a [closed point](../properties/has-closed-point.md).
Let $K$ be [compact](../properties/compact.md). Suppose there is a
countable set $D$ such that whenever $x\in K$ specialises to a
different point $y$, at least one of $x,y$ belongs to $D$.
Then $\overline K$ is compact.

This applies in particular if $K$ is countable or the space has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Distinct closed points have disjoint open neighbourhoods. Hence each
point $x$ has a unique closed specialisation $r(x)$, since any open
neighbourhood of a specialisation contains $x$.

If $y$ is a closed point of $\overline K$, then $y=r(x)$ for some
$x\in K$. Otherwise separate $y$ from $r(x)$ for each $x\in K$,
thereby separating $y$ from $x$. Compactness would then give a
neighbourhood of $y$ missing $K$.

Consequently every closed point of $\overline K$ outside $K$ belongs
to $D\cup r(D)$. From any open cover of $\overline K$ choose finitely
many members covering $K$ and one for each remaining closed point.
These countably many sets cover $\overline K$, since they cover the
closed specialisation of each of its points. The
[countable compactness of $\overline K$](collectionwise-hausdorff-countably-compact-closures.md)
now gives a finite subcover.

If $K$ is countable, take $D=K$. A countable dispersion set works
because a point and its specialisation form a connected pair. $\blacksquare$
