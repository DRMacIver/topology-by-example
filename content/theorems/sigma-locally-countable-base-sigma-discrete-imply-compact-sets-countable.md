---
name: Compact subsets of σ-discrete spaces with a σ-locally countable base
kind: implication
hypotheses: [sigma-locally-countable-base, sigma-discrete]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.compactSets_of_sigmaDiscrete
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space with
a [σ-locally countable base](../properties/sigma-locally-countable-base.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

A compact subspace inherits the σ-locally countable base by
restriction. Being weakly Lindelöf, it is
[second countable](sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md).
Thus its discrete subspaces are countable. The σ-discrete cover
restricts to this subspace, which is therefore
[countable](sigma-discrete-countable-spread-imply-countable.md).
$\blacksquare$
