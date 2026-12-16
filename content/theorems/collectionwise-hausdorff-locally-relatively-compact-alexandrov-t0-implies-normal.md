---
name: Normality of locally relatively compact collectionwise Hausdorff Alexandrov $T_0$ spaces
kind: implication
hypotheses: [collectionwise-hausdorff, locally-relatively-compact, alexandrov, t0]
conclusion: normal
status: lean
lean: TopologyByExample.normal_of_collectionwise_alexandrov
cross_ids:
  pi-base: [T000927]
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[locally relatively compact](../properties/locally-relatively-compact.md)
[Alexandrov](../properties/alexandrov.md) [$T_0$](../properties/t0.md)
space is [normal](../properties/normal.md).

## Proof

The closure of each singleton is compact, being closed in the compact
closure of a neighbourhood. Thus it contains a closed point. Indeed,
in a nonempty compact space every descending chain of nonempty closed
sets has nonempty intersection, so there is a minimal nonempty closed
set. Every point in this set has it as its closure, so $T_0$ makes it
a singleton. As the original singleton closure is closed, the point
is closed in the whole space.

Let $A,B$ be disjoint closed sets. Each has a least open neighbourhood
by the Alexandrov property. If $z$ belongs to both neighbourhoods, its
closure meets both sets, since otherwise the complement of its closure
would be an open neighbourhood of one of them missing $z$. Taking the
closures of the two meeting points yields closed points $p$ and $q$ in
$A$ and $B$ respectively, both in the closure of $\{z\}$. The pair
$\{p,q\}$ is closed and discrete, so $p$ and $q$ have disjoint open
neighbourhoods. Yet both neighbourhoods contain $z$, a contradiction.
$\blacksquare$
