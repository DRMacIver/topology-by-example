---
name: σ-space
aliases: []
role: secondary
cross_ids:
  pi-base: P000177
lean: (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X
lean_invariant: TopologyByExample.Networks.Sigma.invariant
forms:
  adjective: a σ-space
  predicate: is a σ-space
  negation: is not a σ-space
  plural: are σ-spaces
  plural_negation: are not σ-spaces
---
## Definition

A space $X$ is **a σ-space** if it is [regular Hausdorff](regular-hausdorff.md) and has a [σ-locally finite network](sigma-locally-finite-network.md).

## Motivation

σ-spaces form one of the foundational classes in generalised metric space theory, extending [metrizable](metrizable.md) spaces and [cosmic](cosmic.md) spaces into a common framework. Every σ-space is semi-stratifiable and has a $G_\delta$-diagonal, and the class is closed under arbitrary subspaces, countable products, and countable unions of closed subspaces. In the hierarchy of network-based properties, σ-spaces sit directly below [$\aleph$-spaces](aleph-space.md) and metrizable spaces.
