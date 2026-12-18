---
name: Semi-Hausdorff ccc P-spaces are discrete
kind: implication
hypotheses: [semi-hausdorff, countable-chain-condition, p-space]
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_semiHausdorff_ccc_pSpace
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md)
[P-space](../properties/p-space.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [discrete](../properties/discrete.md).

## Proof

By the [ccc P-space argument](semiregular-ccc-p-space-implies-alexandrov.md),
each point $x$ has an open neighbourhood contained in every regular
open neighbourhood of $x$. For each $y\ne x$ one of those regular open
neighbourhoods omits $y$. Thus $\{x\}$ is open. $\blacksquare$
