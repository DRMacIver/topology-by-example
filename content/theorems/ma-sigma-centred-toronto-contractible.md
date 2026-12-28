---
name: Contractions in Toronto spaces up to the continuum under Martin’s axiom for $\sigma$-centred posets
kind: implication
hypotheses: [toronto, path-connected, ~finite, cardinality-at-most-c]
conclusion: contractible
axioms: [martins-axiom-sigma-centred]
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_le_continuum_of_ma
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md).
Every infinite [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md) of
[cardinality at most the continuum](../properties/cardinality-at-most-c.md)
is [contractible](../properties/contractible.md).

## Proof

The [compact partition number equals the continuum](ma-sigma-centred-compact-partition-number.md),
so the [contraction theorem](toronto-compact-partition-contraction.md)
applies. $\blacksquare$
