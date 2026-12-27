---
name: 'σ-locally countable bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: sigma-locally-countable-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[σ-locally countable base](../properties/sigma-locally-countable-base.md) if and only if both
summands do.

## Proof

The summands inherit the property by
[restriction](subspace-basis-multiplicity.md). Conversely,
take the union of bases of the two open summands, pairing
the families with the same index.
At a point use the witnessing neighbourhood inside its own
summand. It is a neighbourhood in the sum and meets no set
from the opposite summand. $\blacksquare$
