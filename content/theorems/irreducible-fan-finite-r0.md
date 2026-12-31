---
name: 'Pseudoradial hereditarily Lindelöf finite-dimensional $R_0$ spaces with countable fan tightness are $k_1$-spaces'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, finite-dimensional, r0, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.FanTightness.compact_test_r0
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [finite-dimensional](../properties/finite-dimensional.md) and
[$R_0$](../properties/r0.md),
then $X$ is a [$k_1$-space](../properties/k1-space.md).

## Proof

Every point closure is indiscrete by $R_0$, hence compact.
Hence every closed irreducible subspace is
[compact](irreducible-fan-finite-dimension.md).
Apply the [criterion using closed irreducible subspaces](irreducible-fan-compact-tests.md). $\blacksquare$
