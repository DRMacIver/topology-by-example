---
name: Projective σ-compactness and projective Rothberger selection give functional countability
kind: implication
hypotheses: [projectively-sigma-compact, projectively-rothberger]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_projectivelySigmaCompact_rothberger
---
## Statement

A space that is both [projectively σ-compact](../properties/projectively-sigma-compact.md)
and [projectively Rothberger](../properties/projectively-rothberger.md) is [functionally countable](../properties/functionally-countable.md).

## Proof

The range of any continuous real function on the space is a separable
metrizable space, and by hypothesis is both σ-compact and Rothberger.
[These conditions force countability](metrizable-sigma-compact-rothberger-implies-countable.md). $\blacksquare$
