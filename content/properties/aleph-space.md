---
name: $\aleph$-space
aliases: []
role: secondary
cross_ids:
  pi-base: P000178
lean: (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X
lean_invariant: TopologyByExample.Networks.Aleph.invariant
forms:
  adjective: an $\aleph$-space
  predicate: is an $\aleph$-space
  negation: is not an $\aleph$-space
  plural: are $\aleph$-spaces
  plural_negation: are not $\aleph$-spaces
---
## Definition

A space $X$ is **an $\aleph$-space** if it is [regular Hausdorff](regular-hausdorff.md) and has a [σ-locally finite $k$-network](sigma-locally-finite-k-network.md).

## Motivation

$\aleph$-spaces generalise [metrizable](metrizable.md) spaces and [$\aleph_0$-spaces](aleph-zero-space.md) by replacing a $\sigma$-locally finite basis (from the Nagata–Smirnov metrization theorem) with a $\sigma$-locally finite $k$-network. They play a central role in generalised metric space theory, particularly in the study of quotient and closed images of metric spaces and in function-space topology. Every $\aleph$-space is a [$\sigma$-space](sigma-space.md), and the class is well behaved under countable products and subspaces.
