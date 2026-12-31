---
name: 'Pseudoradial hereditarily Lindelöf finite-dimensional D-spaces with countable fan tightness are $k_1$-spaces'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, finite-dimensional, van-douwen-d-space, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.FanTightness.compact_test_dSpace
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is a [finite-dimensional](../properties/finite-dimensional.md)
[D-space](../properties/van-douwen-d-space.md),
then $X$ is a [$k_1$-space](../properties/k1-space.md).

## Proof

Each point has [compact closure](finite-dimensional-compact-point-closures.md)
by the D-space property and finite dimension.
Hence every closed irreducible subspace is
[compact](irreducible-fan-finite-dimension.md).
Apply the [criterion using closed irreducible subspaces](irreducible-fan-compact-tests.md). $\blacksquare$
