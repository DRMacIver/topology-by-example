---
name: Countable discrete spaces are topological manifolds
kind: implication
hypotheses: [countable, discrete]
conclusion: topological-manifold
status: lean
lean: TopologyByExample.LocalModels.manifold_of_countable_discrete
---
## Statement

Every [countable](../properties/countable.md) [discrete](../properties/discrete.md) space is a [topological manifold](../properties/topological-manifold.md).

## Proof

A countable discrete space is Hausdorff and second countable, with the singletons forming a countable open base, and every singleton is homeomorphic to $\mathbb{R}^0$. $\blacksquare$
