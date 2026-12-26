---
name: 'Closed discrete sets in separable normal Fréchet–Urysohn spaces'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.exists_qSet
---
## Statement

Let $E$ be closed and discrete in a separable normal
Fréchet–Urysohn Hausdorff space. Then there is a
[$Q$-set](psi-branches-normal.md) in the Cantor space of
cardinality $|E|$.

## Proof

Every partition of $E$ into two sets gives two disjoint closed
sets, which by normality have disjoint open neighbourhoods.
[Code all these separations](separable-traces.md) by one almost
disjoint family. It admits partitioners for every subset of $E$,
so its [Ψ-space is normal](../families/psi-spaces/results/normality.md).
Its [characteristic functions](../families/psi-spaces/results/q-codes.md)
form a $Q$-set, with one distinct point for each member of $E$. $\blacksquare$
