---
name: Compact subsets of submaximal spaces with a σ-locally countable base
kind: implication
hypotheses: [sigma-locally-countable-base, submaximal]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.compactSets_of_submaximal
---
## Statement

A [submaximal](../properties/submaximal.md) space with
a [σ-locally countable base](../properties/sigma-locally-countable-base.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subspace inherits the σ-locally countable base and
is weakly Lindelöf. Hence it is
[second countable](sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md),
so it is separable and has countable spread.
Submaximality passes to subspaces. It follows that this subspace
is [σ-discrete](separable-submaximal-imply-sigma-discrete.md)
and therefore [countable](sigma-discrete-countable-spread-imply-countable.md).
$\blacksquare$
