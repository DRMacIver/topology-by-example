---
name: Small loops in Toronto spaces up to the continuum under Martin’s axiom for $\sigma$-centred posets
kind: implication
hypotheses: [toronto, cardinality-at-most-c]
conclusion: semilocally-simply-connected
axioms: [martins-axiom-sigma-centred]
status: lean
lean: TopologyByExample.TorontoSpace.semiSimple_of_le_continuum_of_ma
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md).
Every [Toronto space](../properties/toronto.md) of
[cardinality at most the continuum](../properties/cardinality-at-most-c.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

By the hypothesis the
[compact partition number equals the continuum](ma-sigma-centred-compact-partition-number.md).
Apply the [loop criterion up to that number](toronto-compact-partition-semilocal.md).
$\blacksquare$
