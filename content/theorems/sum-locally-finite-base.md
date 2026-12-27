---
name: 'Locally finite bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: locally-finite-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[locally finite base](../properties/locally-finite-base.md) if and only if both
summands do.

## Proof

The summands inherit the property by
[restriction](subspace-basis-multiplicity.md). Conversely,
take the union of bases of the two open summands.
At a point use the witnessing neighbourhood inside its own
summand. It is a neighbourhood in the sum and meets no set
from the opposite summand. $\blacksquare$
