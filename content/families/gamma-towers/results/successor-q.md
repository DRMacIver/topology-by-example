---
name: 'A $Q$-set from the increments'
order: 10
status: lean
lean: TopologyByExample.GammaTowers.Chain.largeQ_of_normal
---
## Statement

If the successor subspace is normal, there is an
[uncountable $Q$-set](../../../axioms/uncountable-q-set.md).

## Proof

Apply the [characteristic function criterion](../../psi-spaces/results/q-codes.md)
to the [increment family](successors.md). Its members are
infinite and pairwise almost disjoint, so their characteristic
functions are distinct. This gives a $Q$-set of cardinality
$\aleph_1$. $\blacksquare$
