---
name: Discrete spaces are metrizable
kind: implication
hypotheses: [discrete]
conclusion: metrizable
axioms: []
status: lean
lean: instance
cross_ids:
  mathlib: TopologicalSpace.DiscreteTopology.metrizableSpace
---
## Statement

Every discrete space is metrizable.

## Proof

Let $d(x, y) = 1$ for $x \ne y$ and $d(x, x) = 0$; this is a metric. Its ball
$B(x, 1)$ is $\{x\}$, so every singleton, and hence every set, is open in the
topology of $d$. That is the discrete topology. $\blacksquare$
