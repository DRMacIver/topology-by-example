---
name: Neighbourhoods containing finitely many matched pairs
order: 2
status: lean
lean: TopologyByExample.PairedLuzin.finite_pairs
---
## Statement

Every finite subset of the [paired Luzin space](../index.md) has an
open neighbourhood containing only finitely many pairs $\{y_0,y_1\}$.

## Proof

The parameters of the nonisolated points in the finite set form two
disjoint finite subsets of the real line. Choose disjoint open real
neighbourhoods of these subsets. In each copy adjoin to the finite set
the isolated points whose labels lie in the corresponding neighbourhood.
The resulting set is open. Any matched pair in it has at least one
member in the original finite set. $\blacksquare$
