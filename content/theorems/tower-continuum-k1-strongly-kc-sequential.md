---
name: 'Sequentiality of compactly coherent strongly KC spaces under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [k1-space, strongly-kc]
conclusion: sequential
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactSplitting.sequential_of_strongKC
lean_proof: >-
  @TopologyByExample.CompactSplitting.sequential_of_strongKC X t h2 h1 (TopologyByExample.CompactSplitting.gap_of_tower a1)
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

Cantor's theorem gives $\mathfrak c<2^{\mathfrak c}=2^{\mathfrak t}$.
Every compact subspace inherits the strongly KC property, so it is
[sequentially compact](strongly-kc-power-gap-selection.md)
and hence [sequential](sequentially-compact-strongly-kc-implies-sequential.md).
A sequentially closed set therefore meets every compact subspace in a
relatively closed set. The $k_1$ property makes it closed. $\blacksquare$
