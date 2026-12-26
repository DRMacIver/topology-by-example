---
name: 'Pseudonormality and bounded heights'
order: 15
status: lean
lean: TopologyByExample.ColumnSequences.Data.pseudonormal_iff
---
## Statement

The space is pseudonormal if and only if the heights have a common
eventual bound.

## Proof

*Sufficiency.* A bound gives [metrizability](metrizability.md), hence
normality and pseudonormality.

*Necessity.* The [closed set $Q$](bottom.md) is countable. Its
separation from the [closed set $Y$](tips.md) therefore follows from
pseudonormality and [gives the bound](bound.md). $\blacksquare$
