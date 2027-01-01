---
name: 'Free countable subgroups from compact point closures and meta-Lindelöfness'
kind: general
concerns:
  properties: [local-path-homotopy, dim-at-most-one, compact-point-closures, meta-lindelof]
status: lean
lean: TopologyByExample.isFreeGroup_countable_subgroup_of_compactPoints
---
## Statement

Suppose $X$ is [meta-Lindelöf](../properties/meta-lindelof.md), with
[compact point closures](../properties/compact-point-closures.md),
[dimension at most one](../properties/dim-at-most-one.md) and
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Every countable subgroup of every fundamental group of $X$ is free.

## Proof

Fix $x$ and a countable subgroup $H$ of $G=\pi_1(X,x)$. Choose a loop
$p_a$ representing each $a\in H$ and a based homotopy $F_{a,b}$ from
$p_{ab}$ to the concatenation of $p_b$ followed by $p_a$. These maps
of the square form a countable family. Their images contain all the
loops, by taking $b=1$.

Choose the neighbourhoods given by the path hypothesis and apply the
[order-two refinement for a countable family](order-two-countable-compact-family.md).
Give the underlying set of $X$ the final topology for the maps $F_{a,b}$.
The refining sets are open in this topology. The homotopies and their
boundary paths remain continuous, and the identity back to $X$ is
continuous.

Use the [path lifting construction](order-two-partial-lifts.md) on the
refining sets. The path increments are computed in $G$ by projecting
paths back to $X$. They depend only on the endpoints within each chart
and agree for homotopic paths. The multiplicity bound lets us lift
increments consistently on overlaps to the free group on $G$.
Developing the loops gives lifts $L(a)$ projecting to $a$. Subdividing
each square into rectangles carried by single charts gives
$L(ab)=L(a)L(b)$ for every $a,b\in H$. Hence $L$ embeds $H$ into a
free group, so $H$ is free by the Nielsen–Schreier theorem. $\blacksquare$
