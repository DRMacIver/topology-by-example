---
name: Complete normality for graphs over P-spaces with clopen cuts
kind: general
concerns: {properties: [completely-normal, p-space, baire, regular, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.completely_normal
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) in which every nowhere dense set has
a clopen neighbourhood inside every prescribed open neighbourhood.
Let $Y$ be regular and second countable. Any subspace
$X\subseteq D\times Y$ on which the first projection is injective
is [completely normal](../properties/completely-normal.md).

## Proof

A nowhere dense set $E\subseteq D$ is closed, since each point outside $E$
is missed by a clopen neighbourhood of $E$. As $D$ is also an
[almost P-space](p-space-implies-almost-p-space.md), it is
[Baire](nodec-almost-p-space-imply-baire.md).

Let $A,B$ be separated subsets of $X$. We use rectangles in the
product, always taking traces on $X$.

For each member $K_n$ of a countable base of $Y$ let $H_n$ be the
union of all open sets $H\subseteq D$ for which
$H\times\overline{K_n}$ misses $B$. The rectangles $H_n\times K_n$
cover $A$. Indeed, around each of its points take an open rectangle
missing $B$, then shrink its vertical side to a basic open set with
closure in that side. Build a second list covering $B$ with the
roles reversed.

Remove from $D$ the boundaries of all the horizontal sets in both
lists. The remaining set $G$ is dense by Baire and open by the
P-space property. Interleave the lists and remove from each rectangle
the closed rectangles $\overline H\times\overline K$ of all earlier
terms on the opposite list. The two resulting unions are disjoint
and open. Over $G$ they still cover their respective sets, since
membership in $\overline H$ there implies membership in $H$.

Treat the points of $A\cup B$ over $D\setminus G$ separately.
Give their horizontal projections the label of a rectangle covering
the point on the appropriate list. Injectivity makes the assignment
unambiguous once a rectangle is chosen for each point. The labelled
set is nowhere dense. Take [pairwise disjoint clopen neighbourhoods
$C_n$ of the label classes](clopen-cuts-disjoint-labels.md)
inside the corresponding horizontal sets, with clopen union.

For each side let $P$ be the union of its $C_n\times K_n$ and $F$
the union of its $C_n\times\overline{K_n}$. Then $P$ is open and
$F$ is closed, as the $C_n$ and the complement of their union form
an open partition. Each $F$ misses the opposite set, and the two
$F$'s are disjoint. From each of the earlier open unions remove the
opposite $F$ and add its own $P$. These are the required disjoint
open neighbourhoods. $\blacksquare$
