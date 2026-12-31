---
name: 'Separating compact sets of countable character in collectionwise Hausdorff spaces'
kind: general
concerns:
  properties: [collectionwise-hausdorff, compact, has-closed-point, pointwise-countable-type]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.separate_of_outer_character
---
## Statement

In a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space suppose every point specialises to a [closed point](../properties/has-closed-point.md).
Let $K$ be a [compact](../properties/compact.md) set with a countable
outer base, as in the definition of
[pointwise countable type](../properties/pointwise-countable-type.md).
If $F$ is closed and misses $\overline K$, then $K$ and $F$ have
disjoint open neighbourhoods.

## Proof

Two points with disjoint closures have disjoint open neighbourhoods.
Indeed, choose a closed specialisation of each and separate the resulting
closed discrete pair. Any open neighbourhood of a specialisation
contains the original point. Thus each $y\in F$ can be separated
from each $x\in K$, and hence from $K$ by compactness.

Let $B_n$ be a decreasing open outer base at $K$. Suppose every
$\overline{B_n}$ meets $F$. Choose a closed point
$y_n\in F\cap\overline{B_n}$ by taking a closed specialisation
of any point of this intersection.

The set $D=\{y_n:n\in\mathbb N\}$ is closed and discrete. Outside
$F$ there is nothing to check. At $y\in F$ take disjoint open
neighbourhoods $U,V$ of $y,K$ respectively. Eventually $B_n\subseteq V$,
so $U$ misses all but finitely many $y_n$. The exceptional points
other than $y$ can be removed from $U$ since they are closed.

For each $x\in K$ choose a closed specialisation $p$. Then $p\notin D$.
Expand $D\cup\{p\}$ to pairwise disjoint open neighbourhoods.
The one at $p$ contains $x$ and its closure misses $D$.
Finitely many such neighbourhoods cover $K$, so their union contains
some $B_n$ while its closure misses $y_n$, a contradiction.

Thus some $\overline{B_n}$ misses $F$, giving the required separation.
$\blacksquare$
