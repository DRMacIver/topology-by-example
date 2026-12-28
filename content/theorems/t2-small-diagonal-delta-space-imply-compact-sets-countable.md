---
name: Compact subsets under the δ property and a small diagonal
kind: implication
hypotheses: [t2, small-diagonal, delta-space]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SmallDiagonal.compactSetsCountable_of_delta
---
## Statement

A [Hausdorff](../properties/t2.md) space with a
[small diagonal](../properties/small-diagonal.md) and the
[Gerlits–Nagy δ property](../properties/delta-space.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subspace is closed, so it
[inherits the δ property](delta-space-inducing-closed-range.md).
It is metacompact, hence
[Rothberger](delta-space-metacompact-implies-rothberger.md)
and therefore [scattered](compact-t2-rothberger-implies-scattered.md).
The [small diagonal passes to subspaces](small-diagonal-injections.md).
Since the compact subspace is also regular and Lindelöf,
[it is countable](lindelof-regular-scattered-small-diagonal-imply-countable.md).
$\blacksquare$
