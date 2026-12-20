---
name: A countable intersection criterion for well-filteredness
kind: general
concerns:
  properties: [unique-sequential-limits, compact, sequentially-compact, well-filtered]
status: lean
lean: TopologyByExample.wellFiltered_of_countable_intersections
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and all its [compact](../properties/compact.md) subsets are
[sequentially compact](../properties/sequentially-compact.md).
Assume that every nonempty subspace in which any countable family of
nonempty open sets has nonempty intersection is a singleton.
Then $X$ is [well-filtered](../properties/well-filtered.md).

## Proof

Suppose a filtered family $\mathcal K$ of compact saturated sets has
intersection contained in an open set $U$, yet each member meets
$X\setminus U$. Take a minimal closed subset $F$ of $X\setminus U$
meeting every member. Such a set exists by Zorn's lemma. Indeed,
for each $K\in\mathcal K$, the traces on $K$ of a nonempty chain of
candidate sets have the finite intersection property, so their
intersection meets $K$ by compactness.

Let $V_n$ be a sequence of open sets in $X$ each meeting $F$.
By minimality, each $F\setminus V_n$ misses some $K_n\in\mathcal K$.
Filteredness gives a member of $\mathcal K$ inside each finite
intersection $K_0\cap\cdots\cap K_n$, so choose
$x_n\in F\cap K_0\cap\cdots\cap K_n$.

In $K_0$ take a subsequence converging to a point $x$.
Closedness gives $x\in F$. For each $m$, the subsequence eventually
lies in $K_m$, so a further subsequence converges to a point of $K_m$.
Uniqueness of limits gives $x\in K_m$, whence $x\in V_m$.

Thus the countable intersection hypothesis makes $F$ a singleton.
Its point belongs to every member of $\mathcal K$ and lies outside
$U$, a contradiction. $\blacksquare$
