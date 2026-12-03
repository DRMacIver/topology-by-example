---
name: Countable T1 P-spaces are discrete
kind: implication
hypotheses:
- p-space
- countable
- t1
conclusion: discrete
status: lean
lean: TopologyByExample.PSpace.discreteTopology_of_countable
references:
- source: misra-1972
  locator: Proposition 4.1, proof
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [discrete](../properties/discrete.md).

## Proof

Every subset of $X$ is countable and hence [closed](p-space-countable-closed.md). Taking complements shows that every subset is open, so $X$ is discrete. $\blacksquare$
