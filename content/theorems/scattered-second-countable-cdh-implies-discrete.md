---
name: Second countable scattered countable dense homogeneous spaces are discrete
kind: implication
hypotheses:
- second-countable
- scattered
- countable-dense-homogeneous
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.scattered_secondCountable_cdh_discrete
---
## Statement

Every [second countable](../properties/second-countable.md) [scattered](../properties/scattered.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [discrete](../properties/discrete.md).

## Proof

A second countable scattered space $X$ is countable, and its set $I$ of isolated points is countable and dense. An autohomeomorphism mapping $I$ onto $X$ shows that every point of $X$ is isolated. $\blacksquare$
