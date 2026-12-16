---
name: 'Compact Hausdorff tests in a cofinite space'
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: ~k3-space
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_k_three
cross_ids:
  pi-base: [T000797]
---
## Statement

An infinite cofinite space fails to be a $k_3$-space.

## Proof

Every infinite subspace is itself cofinite, so any two nonempty open
sets in it meet. Thus every Hausdorff subspace is finite and discrete.
Every subset therefore meets each compact Hausdorff subspace in a
relatively closed set. But the complement of a single point is not closed.
$\blacksquare$
