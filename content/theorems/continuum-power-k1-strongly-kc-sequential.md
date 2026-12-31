---
name: 'Sequentiality of compactly coherent strongly KC spaces under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [k1-space, strongly-kc]
conclusion: sequential
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.CompactSplitting.sequential_of_strongKC
lean_proof: >-
  @TopologyByExample.CompactSplitting.sequential_of_strongKC X t h2 h1 (TopologyByExample.CompactSplitting.gap_of_power a1)
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

The [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$
is at least $\aleph_1$, so
$\mathfrak c<2^{\aleph_1}\le2^{\mathfrak t}$.
Every compact subspace inherits the strongly KC property, so it is
[sequentially compact](strongly-kc-power-gap-selection.md)
and hence [sequential](sequentially-compact-strongly-kc-implies-sequential.md).
A sequentially closed set therefore meets every compact subspace in a
relatively closed set. The $k_1$ property makes it closed. $\blacksquare$
