---
name: Finite covering dimension and duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.UncountableDuplicate.finiteDimensional_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [finite-dimensional](../properties/finite-dimensional.md)
if and only if $X$ is.

## Proof

The projection onto the original copy is a retraction. Every point
outside that copy is isolated, so the two spaces have the same
[covering dimension bounds](covering-dimension-isolated-complement.md). $\blacksquare$
