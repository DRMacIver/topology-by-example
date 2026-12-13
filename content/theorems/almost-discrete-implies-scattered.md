---
name: Every almost discrete space is scattered
kind: implication
hypotheses: [almost-discrete]
conclusion: scattered
status: lean
lean: TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is [scattered](../properties/scattered.md).

## Proof

Let $p$ be the unique non-isolated point of $X$, and let $S \subseteq X$ be nonempty. If $S$ contains any point $x \neq p$, then $\{x\}$ is open in $X$ and hence $x$ is isolated in $S$. Otherwise $S = \{p\}$, and $p$ is isolated in $S$. $\blacksquare$
