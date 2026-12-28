---
name: 'σ-point-finite bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: sigma-point-finite-base
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[σ-point-finite base](../properties/sigma-point-finite-base.md) if and only if both
summands do.

## Proof

The summands inherit the property by
[restriction](subspace-basis-multiplicity.md). Conversely,
take the union of bases of the two open summands, pairing
the families with the same index.
A point belongs only to sets from its own summand, so it
belongs to only finitely many members of each combined family. $\blacksquare$
