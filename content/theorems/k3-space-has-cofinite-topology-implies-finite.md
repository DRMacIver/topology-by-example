---
name: 'A $k_3$-space with the cofinite topology is finite'
kind: implication
hypotheses: [k3-space, has-cofinite-topology]
conclusion: finite
status: lean
lean: TopologyByExample.CompactTests.finite_of_three_cofinite
---
## Statement

A $k_3$-space with the cofinite topology is finite.

## Proof

Each subspace inherits the [cofinite topology](../properties/has-cofinite-topology.md).
An infinite such subspace cannot be Hausdorff, since any two nonempty open
sets intersect. Thus every compact Hausdorff subspace is finite, hence
discrete. Every subset therefore passes the [$k_3$ test](../properties/k3-space.md)
for closedness, so the whole space is discrete. An infinite cofinite
space is not discrete. $\blacksquare$
