---
name: "σ-compactness is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-sigma-compact, result.sigma-compact]
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.power
---
## Statement

If a [countable power](../operators/countable-power.md) [is locally σ-compact](../properties/locally-sigma-compact.md),
then it [is σ-compact](../properties/sigma-compact.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[is a continuous image of this neighbourhood](countable-power-neighbourhood-retract.md).
Map the members of a countable compact cover of the neighbourhood
onto their images. These compact images cover the power. $\blacksquare$
