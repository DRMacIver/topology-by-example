---
name: Continuous maps from P-spaces have open fibres in first-countable T1 targets
kind: general
status: lean
lean: TopologyByExample.PSpace.isOpen_fiber
references:
- source: misra-1972
  locator: Section 5
concerns:
  properties:
  - p-space
---
## Statement

Let $X$ be a [P-space](../properties/p-space.md), let $Y$ be [first countable](../properties/first-countable.md) and [T₁](../properties/t1.md), and let $f : X \to Y$ be continuous. Then every fibre of $f$ is open in $X$.

## Proof

Let $y \in Y$, and choose a countable open neighbourhood base $\mathcal{B}$ at $y$. Because $Y$ is T₁, every point $z \ne y$ is excluded by some open neighbourhood of $y$ and hence by some member of $\mathcal{B}$, so $\{y\} = \bigcap \mathcal{B}$. Therefore $f^{-1}(\{y\}) = \bigcap_{B \in \mathcal{B}} f^{-1}(B)$ is a countable intersection of open subsets of $X$, which is open because $X$ is a P-space. $\blacksquare$
