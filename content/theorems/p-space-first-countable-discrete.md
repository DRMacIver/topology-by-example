---
name: First-countable T1 P-spaces are discrete
kind: implication
hypotheses:
- p-space
- first-countable
- t1
conclusion: discrete
status: lean
lean: TopologyByExample.PSpace.discreteTopology
references:
- source: misra-1972
  locator: Section 4
---
## Statement

Every [first countable](../properties/first-countable.md) [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [discrete](../properties/discrete.md).

## Proof

Let $x \in X$ and let $\mathcal{B}$ be a countable open neighbourhood base at $x$. Because $X$ is T₁, every point $y \ne x$ lies outside some open neighbourhood of $x$ and hence outside some member of $\mathcal{B}$, so $\bigcap \mathcal{B} = \{x\}$. Because $X$ is a P-space and $\mathcal{B}$ is countable, $\{x\}$ is open. Thus every singleton is open and $X$ is discrete. $\blacksquare$
