---
name: 'Closed compact neighbourhoods from weak local compactness and a sequential quotient'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, sequential, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.relative
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.relative h1 h2 (.inl h4)
---
## Statement

A [sequential](../properties/sequential.md),
[weakly locally compact](../properties/weakly-locally-compact.md) space $X$ with
[compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The [Kolmogorov quotient is weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md)
and admits a [continuous retraction to its closed points](closed-point-separation-sequential-retraction.md)
taking each point to a specialisation. The
[compact neighbourhood criterion](closed-point-retractions-compact-neighbourhoods.md)
therefore gives closed compact neighbourhoods in the quotient. This
[property passes back to $X$](kolmogorov-quotient-locally-relatively-compact.md). $\blacksquare$
