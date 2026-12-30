---
name: Compact intersections in dimension at most one under PFA
kind: general
concerns: {properties: [t1, dim-at-most-one, countable-tightness, compact, countably-compact]}
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactGDelta.compact_pair_one
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be a [$T_1$](../properties/t1.md) space of
[dimension at most one](../properties/dim-at-most-one.md) and
[countable tightness](../properties/countable-tightness.md).
If $K,L\subseteq X$ are [compact](../properties/compact.md) and
$K\cap L$ is [countably compact](../properties/countably-compact.md),
then $K\cap L$ is compact.

## Proof

Any three distinct points have open neighbourhoods with empty common
intersection. Indeed, the complements of the three pairs form an open
cover. Shrinking this cover to multiplicity at most two gives the desired
neighbourhoods, since each point belongs to only one original member.

Suppose $H=K\cap L$ is noncompact. Extend an open cover of $H$ with
no finite subcover to a maximal family $\mathcal M$ of open sets with
that property. Zorn's lemma applies since any finite subset of the
union of a chain already lies in one member. For any open
$V\notin\mathcal M$, adding $V$ gives a finite subcover, so $V$ contains
$H$ minus a finite union of members of $\mathcal M$.

Compactness gives a point $p$ of $K$ and a point $q$ of $L$ missed by
$\mathcal M$. They are distinct since $\mathcal M$ covers $H$. There
is no third missed point. Otherwise any open neighbourhoods of the
three would intersect by the preceding finite subcover argument.
In particular $p$ is the only missed point of $K$ and $q$ the only
one of $L$.

Let $B$ be $H$ minus a finite union of members of $\mathcal M$.
Some $y\in B$ satisfies
$$
p\in\overline{U\cap B}\quad\text{for every open neighbourhood }U\text{ of }y.
$$
Indeed, otherwise choose for each $y\in B$ a neighbourhood $U_y$
violating this condition. The compact set $K\cap\overline{U_y\cap B}$
misses $p$, so is covered by a finite union $V_y$ of members of
$\mathcal M$. As a closed subspace of $H$, the set $B$ is countably
compact. The [open enlargement theorem](pfa-compact-open-enlargements.md)
gives finitely many $V_y$ covering $B$, contradicting the choice of
$\mathcal M$. The same assertion holds for $q$ using $L$.

Let $W$ be the union of all open sets $V$ with
$q\notin\overline{V\cap H}$. Then $W\in\mathcal M$. Otherwise $W$
contains some $B$ as above, contradicting the assertion for $q$.
Apply the assertion for $p$ with $B=H\setminus W$, obtaining $y\in B$.
Any open neighbourhoods of $p$ and $y$ intersect in a point of $B$.
Their intersection therefore meets every neighbourhood of $q$ by the
definition of $W$. This contradicts the separation of the three
distinct points $p,q,y$. $\blacksquare$
