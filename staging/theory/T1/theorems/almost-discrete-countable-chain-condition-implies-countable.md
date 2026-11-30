---
name: Almost discrete spaces satisfying the countable chain condition are countable
kind: implication
hypotheses: [almost-discrete, countable-chain-condition]
conclusion: countable
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.countable
cross_ids:
  pi-base: [T000908]
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[countable](../properties/countable.md).

## Proof

Let $X$ be almost discrete, with $p$ its only point that is not isolated. The sets
$\{x\}$, $x \ne p$, are nonempty and open, and distinct ones are disjoint. By the
countable chain condition there are only countably many of them, so
$X \setminus \{p\}$ is countable, and so is $X$. $\blacksquare$
