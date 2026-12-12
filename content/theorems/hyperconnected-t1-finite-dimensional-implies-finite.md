---
name: Finite-dimensional hyperconnected T₁ spaces are finite
kind: implication
hypotheses: [hyperconnected, t1, finite-dimensional]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_preirreducible_t1_finiteDimensional
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[hyperconnected](../properties/hyperconnected.md) [$T_1$](../properties/t1.md)
space is [finite](../properties/finite.md).

## Proof

Suppose the covering dimension is at most $n$ and choose $n+2$ distinct
points. For each chosen point take the complement of all the other chosen
points. These sets are open by $T_1$ and cover the space. Each chosen point
belongs to just one member, so every open shrinking that still covers the
space has $n+2$ nonempty members. Hyperconnectedness makes their intersection
nonempty, contradicting the bound $n+1$ on the multiplicity of a suitable
shrinking. $\blacksquare$
