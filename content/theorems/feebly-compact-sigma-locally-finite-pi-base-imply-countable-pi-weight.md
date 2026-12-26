---
name: 'Feeble compactness makes every σ-locally finite $\pi$-base countable'
kind: implication
hypotheses: [sigma-locally-finite-pi-base, feebly-compact]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.countable_of_feeblyCompact
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

An infinite locally finite family of nonempty open sets would
contain a sequence of distinct members. Each point would have a
neighbourhood meeting only finitely many terms, contradicting
feeble compactness. Hence the $\pi$-base is a countable union
of finite families. $\blacksquare$
