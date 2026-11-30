---
name: Discrete spaces satisfying the countable chain condition are countable
kind: implication
hypotheses: [countable-chain-condition, discrete]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_ccc_of_discreteTopology
cross_ids:
  pi-base: [T000042, T000066, T000119, T000218, T000263, T000274, T000277, T000307]
---
## Statement

Every [discrete](../properties/discrete.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[countable](../properties/countable.md).

## Proof

In a discrete space $X$ the singletons $\{x\}$, $x \in X$, are nonempty open
sets, and distinct singletons are disjoint. By the countable chain condition the
family $\{\{x\} : x \in X\}$ is countable. The map $x \mapsto \{x\}$ is an
injection of $X$ into this family, so $X$ is countable. $\blacksquare$
