---
name: 'Pseudoradial strongly KC $k_1$-spaces are sequential'
kind: implication
hypotheses: [k1-space, strongly-kc, pseudoradial]
conclusion: sequential
status: lean
lean: TopologyByExample.StronglyKCSpace.sequential_of_pseudoradial
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

A compact subspace is countably compact, hence closed by the strongly KC
property. As a [closed subspace](closed-subspace-pseudoradial.md) it is
pseudoradial, so it is
[sequentially compact](countably-compact-pseudoradial-sequentially-compact.md).
Apply the [compact subspace test](strongly-kc-k1-sequential-compact-tests.md).
$\blacksquare$
