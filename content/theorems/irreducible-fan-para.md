---
name: 'Pseudoradial hereditarily Lindelöf countably paracompact spaces with countable fan tightness are $k_1$-spaces'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, countably-paracompact, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.FanTightness.compact_test_para
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [countably paracompact](../properties/countably-paracompact.md),
then $X$ is a [$k_1$-space](../properties/k1-space.md).

## Proof

Each closed irreducible subspace inherits countable paracompactness,
so it is [countably compact](countably-paracompact-hyperconnected-implies-countably-compact.md).
Since it is also Lindelöf, it is
[compact](lindelof-countably-compact-implies-compact.md).
Apply the [criterion using closed irreducible subspaces](irreducible-fan-compact-tests.md). $\blacksquare$
