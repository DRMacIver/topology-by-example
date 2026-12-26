---
name: Finite range of locally constant maps
kind: general
concerns: {properties: [pseudocompact]}
status: lean
lean: TopologyByExample.PseudocompactSpace.finite_range
---
## Statement

Every locally constant map with [pseudocompact](../properties/pseudocompact.md)
domain has finite range.

## Proof

Otherwise select distinct nonempty fibres $F_n$ for $n\in\mathbb N$.
Assign value $n$ throughout $F_n$ and zero elsewhere. This defines
an unbounded real function. It is continuous because it is constant
on each of the original open fibres, contradicting pseudocompactness. $\blacksquare$
