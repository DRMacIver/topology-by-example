---
name: Covering a compact set by the saturations of countably many points
kind: general
concerns:
  properties: [first-countable, sigma-discrete, compact, countable-type]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countable_subset_of_compact
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of a
[first countable](../properties/first-countable.md),
[σ-discrete](../properties/sigma-discrete.md) space $X$. There is a
countable $A\subseteq K$ such that every open set containing $A$
contains $K$.

Equivalently, for each $x\in K$ there is an $a\in A$ such that
every open neighbourhood of $a$ contains $x$. In other words, the
saturations of the points of $A$ cover $K$, where the saturation of
a point is the intersection of its open neighbourhoods. If no such
$a$ exists, $X\setminus\overline{\{x\}}$ contains $A$ and misses $x$.

## Proof

Work in $K$ with its subspace topology, which is again first countable
and σ-discrete. Call a subset $C$ of $K$ *small* if there is a
countable $A\subseteq K$ such that every open set containing $A$
contains $C$. The set $A$ need not lie in $C$.

Suppose $C$ is compact and small. At each point of a witnessing set
$A$ choose a countable base of open neighbourhoods. From the resulting
countable family take all finite unions that contain $C$. Every open
set $U$ containing $A$ contains one of these unions. Indeed the basic
neighbourhoods contained in $U$ cover $A$, so their union contains
$C$, and compactness gives a finite subcover.

Now let $F$ be closed and not small. We can remove an open neighbourhood
of $C$ from $F$ and still leave a set that is not small. Otherwise for
each of the countably many finite unions $W$ above, take a countable
set witnessing that $F\setminus W$ is small. Adjoin all those sets to
$A$. Any open set containing the enlarged countable set contains some
$W$ and also $F\setminus W$. This would make $F$ small.

Let $D$ be a discrete subspace of $K$. We claim there is a closed
subset of $F$ disjoint from $D$ that is not small. For each $d\in D$
choose an open neighbourhood meeting $D$ only at $d$, and take their
union $U$. If $F\setminus U$ is not small we are done. Otherwise this
set is compact and small. Remove a neighbourhood of it as above,
leaving a closed set $F'\subseteq F\cap U$ that is not small.
Finitely many of the chosen neighbourhoods cover $F'$ by compactness,
so $F'\cap D$ is finite. Remove a neighbourhood of this finite set
from $F'$ by the same argument. This proves the claim.

If $K$ were not small, applying the claim successively to the members
of a countable discrete cover would give a decreasing sequence of
nonempty closed subsets of $K$ with empty intersection, contradicting
compactness. Thus $K$ is small. The witnessing countable set works
in $X$ as well, by taking traces of open sets on $K$. $\blacksquare$
