---
name: "Finiteness from unique sequential limits and discrete subspaces"
kind: implication
hypotheses: [unique-sequential-limits, no-infinite-discrete-subspace]
conclusion: finite
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.finite_of_unique
---
## Statement

A space with [unique sequential limits](../properties/unique-sequential-limits.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [finite](../properties/finite.md).

## Proof

With unique sequential limits, [every infinite subset contains an
infinite discrete subset](unique-sequential-limits-infinite-discrete-subset.md).
Apply this to the whole space. $\blacksquare$
