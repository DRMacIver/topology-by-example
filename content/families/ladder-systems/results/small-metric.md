---
name: 'Metrizability of all small subspaces'
order: 14
status: lean
lean: TopologyByExample.LadderSystems.Data.smallCuts_iff
---
## Statement

For any infinite cardinal $\kappa$, all subspaces of $X$ of size
at most $\kappa$ are metrizable if and only if every family of
at most $\kappa$ ladders admits pairwise disjoint tails.

## Proof

*Sufficiency.* Apply the disjoint-tail condition to the tips
in the subspace. The [subspace criterion](subspaces.md) applies
even when some nodes have been omitted.

*Necessity.* For a chosen family of size at most $\kappa$, keep all
its tips and all nodes on the chosen ladders. This costs only
countably many points per tip. Apply the [criterion](subspaces.md)
to this metrizable subspace. All nodes relevant to the chosen
ladders have been retained, giving the desired disjoint tails. $\blacksquare$
