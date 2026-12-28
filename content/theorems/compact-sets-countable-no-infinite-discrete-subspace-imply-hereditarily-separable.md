---
name: Hereditary separability from countable compact subsets and finite discrete subspaces
kind: implication
hypotheses: [compact-sets-countable, no-infinite-discrete-subspace]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.CompactSetsCountable.hereditarilySeparable
---
## Statement

If a space has [only countable compact subsets](../properties/compact-sets-countable.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md),
it is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Each subspace still has no infinite discrete subspace, so it
[has a dense compact subset](no-infinite-discrete-subspace-dense-compact.md).
That subset is compact in the whole space, hence countable.
$\blacksquare$
