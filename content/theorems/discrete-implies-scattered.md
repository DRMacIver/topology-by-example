---
name: Discrete spaces are scattered
kind: implication
hypotheses: [discrete]
conclusion: scattered
status: lean
lean: TopologyByExample.DiscreteTopology.scatteredSpace
cross_ids:
  pi-base: [T000042, T000119, T000218, T000307]
---
## Statement

Every [discrete](../properties/discrete.md) space is
[scattered](../properties/scattered.md): every nonempty subset $S$ has a point $x$
isolated in $S$, that is, some open set meets $S$ in $\{x\}$ alone.

## Proof

Let $S$ be a nonempty subset of a discrete space $X$, and let $x \in S$. The set
$\{x\}$ is open and meets $S$ in $\{x\}$ alone, so $x$ is isolated in $S$.
$\blacksquare$
