---
name: Almost discrete T₁ spaces are zero-dimensional
kind: implication
hypotheses: [almost-discrete, t1]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensional_of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md)
[T₁](../properties/t1.md) space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Each isolated point gives a clopen singleton. An open neighbourhood of
the unique nonisolated point has open complement, since that complement
consists of isolated points. These clopen sets form a base. $\blacksquare$
