---
name: Disjoint dense sets inside any dense set
kind: general
concerns: {properties: [t1, second-countable, has-isolated-point, omega-resolvable]}
status: lean
lean: TopologyByExample.ProjectiveTree.split_dense
---
## Statement

In a [second-countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space without
[isolated points](../properties/has-isolated-point.md), every
dense set contains a sequence of pairwise disjoint dense sets.

## Proof

Fix a countable basis $\mathcal B$ of nonempty open sets.
Each $B\in\mathcal B$ meets the given dense set in infinitely
many points. Otherwise this intersection would be closed but
dense in $B$, making $B$ a nonempty finite open set. In a $T_1$
space its points would then be isolated.

Enumerate $\mathcal B\times\mathbb N$. For each pair $(B,n)$
choose a previously unused point of the dense set in $B$.
The points with second index $n$ form the required $n$th set. $\blacksquare$
