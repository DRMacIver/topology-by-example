---
name: R₁ ccc P-spaces are Alexandrov
kind: implication
hypotheses: [r1, countable-chain-condition, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrov_of_r1_ccc_pSpace
---
## Statement

Every [R₁](../properties/r1.md) [P-space](../properties/p-space.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [Alexandrov](../properties/alexandrov.md).

## Proof

By the [ccc P-space argument](semiregular-ccc-p-space-implies-alexandrov.md),
each point $x$ has an open neighbourhood $W$ contained in the closure
of every open neighbourhood of $x$. Any point distinguishable from $x$
admits an open neighbourhood disjoint from one of $x$ by R₁, and hence
lies outside $W$. Therefore $W$ is the least open neighbourhood of $x$.
This makes all intersections of open sets open. $\blacksquare$
