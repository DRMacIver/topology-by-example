---
name: Free countable subgroups of fundamental groups in dimension at most one
kind: general
concerns:
  properties: [dim-at-most-one, countably-paracompact, meta-lindelof, semilocally-simply-connected]
status: lean
lean: TopologyByExample.isFreeGroup_countable_subgroup_fundamental
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md), of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose each point has an open neighbourhood in which any two paths
with the same endpoints are homotopic relative to those endpoints
in $X$. Then every countable subgroup of every fundamental group of
$X$ is free.

## Proof

Fix a countable subgroup $H$ of $G=\pi_1(X,x)$ and choose a loop $p_a$
representing each $a\in H$. For every $a,b\in H$ choose a based
homotopy between $p_{ab}$ and the loop traversing $p_b$ and then $p_a$.
The union $S$ of the images of the homotopies contains all the chosen
loops and is separable, being a countable union of images of squares.

Take a point-countable open refinement of the given neighbourhoods.
Only countably many members meet $S$, since each such member meets
a fixed countable dense subset of $S$. These members cover $\overline S$.
Add $X\setminus\overline S$ and take a locally finite open refinement.
Grouping its members according to a containing member of the countable
cover gives a countable locally finite open cover $(V_i)$.

Shrink this cover to an open cover of multiplicity at most two.
Indeed, start with the single remainder $R_0=X$. At stage $i$ split
$R_i$ into its intersections with $V_i$ and with $\bigcup_{j>i}V_j$.
Together with the earlier sets this gives a finite cover. Shrink it
to multiplicity at most two by the dimension bound, grouping refining
sets by the original member to which they were assigned. Keep the
last set as $R_{i+1}$. Restore the earlier sets outside $\overline{R_i}$
by adding back their intersections with its open complement. This
preserves the bound since only earlier sets occur there. The successive
sets assigned to any fixed $V_i$ decrease. Locally they eventually
stop changing, since every point has an open neighbourhood missing
all sufficiently late $V_j$ and hence the closures of all sufficiently
late remainders. Their intersections therefore form the required open
cover.

Discard the sets assigned to $X\setminus\overline S$. The remaining
sets cover $S$ with multiplicity at most two. Apply the
[path lifting construction](order-two-partial-lifts.md) on these sets.
It assigns to each chosen loop $p_a$ an element $L(a)$ of the free
group $F(G)$ projecting to $a$. The grid argument on each chosen
homotopy gives $L(ab)=L(a)L(b)$ simultaneously for all $a,b\in H$.
Thus $L$ embeds $H$ in $F(G)$, and the Nielsen–Schreier theorem gives
freeness. $\blacksquare$
