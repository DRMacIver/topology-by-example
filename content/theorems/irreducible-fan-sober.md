---
name: 'Pseudoradial hereditarily Lindelöf countably metacompact quasi-sober spaces with countable fan tightness are $k_1$-spaces'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, countably-metacompact, quasi-sober, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.FanTightness.compact_test_sober
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [quasi-sober](../properties/quasi-sober.md),
then $X$ is a [$k_1$-space](../properties/k1-space.md).

## Proof

Each closed irreducible subspace is the closure of a point $x$.
It is Lindelöf, so reduce any cover of it by open sets of $X$ to a
countable one. Adjoin its complement and take a point-finite open refinement
covering $X$. Every member meeting the point closure contains $x$, so
only finitely many meet it. Thus the point closure is compact.
Apply the [criterion using closed irreducible subspaces](irreducible-fan-compact-tests.md). $\blacksquare$
