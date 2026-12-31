---
name: 'Pseudoradial hereditarily Lindelöf finite-dimensional countably metacompact spaces with countable fan tightness are $k_1$-spaces'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, finite-dimensional, countably-metacompact, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.FanTightness.compact_test_meta
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [finite-dimensional](../properties/finite-dimensional.md) and
[countably metacompact](../properties/countably-metacompact.md),
then $X$ is a [$k_1$-space](../properties/k1-space.md).

## Proof

Every point $x$ has compact closure. Indeed, reduce any cover of
$\overline{\{x\}}$ by open sets of $X$ to a countable one by
Lindelöfness. Adjoin the complement of the closure and take a
point-finite open refinement covering $X$. The members meeting
$\overline{\{x\}}$ all contain $x$, so finitely many suffice.
Hence every closed irreducible subspace is
[compact](irreducible-fan-finite-dimension.md).
Apply the [criterion using closed irreducible subspaces](irreducible-fan-compact-tests.md). $\blacksquare$
