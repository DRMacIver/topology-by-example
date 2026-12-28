---
name: Feeble compactness and a σ-locally countable base
kind: implication
hypotheses: [feebly-compact, sigma-locally-countable-base]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.FeeblyCompactSpace.weaklyLindelof_of_sigmaLocallyCountableBase
---
## Statement

A [feebly compact](../properties/feebly-compact.md) space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Given an open cover, retain just the basic open sets contained in some
member of the cover. They still cover the space and still form a countable
union of locally countable families. Choose a
[countable subfamily with dense union](feebly-compact-locally-countable-layers.md)
and enlarge each of its members to a member of the original cover.
$\blacksquare$
