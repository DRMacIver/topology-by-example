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

Let $X$ be a P-space, let $Y$ be first countable and T₁, and let $f : X \to Y$ be continuous. Every fibre of $f$ is open in $X$.

## Proof

For $y \in Y$, the singleton $\{y\}$ is the intersection of a countable open neighbourhood base at $y$. Its inverse image is therefore a countable intersection of open subsets of $X$, and is open by the P-space property. $\blacksquare$
