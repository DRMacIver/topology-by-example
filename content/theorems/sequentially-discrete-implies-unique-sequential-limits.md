---
name: Sequentially discrete spaces have unique sequential limits
kind: implication
hypotheses: [sequentially-discrete]
conclusion: unique-sequential-limits
status: lean
lean: TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md) space has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

A sequence converging to $x$ and $y$ is eventually equal to $x$ and eventually
equal to $y$, so $x=y$. $\blacksquare$
