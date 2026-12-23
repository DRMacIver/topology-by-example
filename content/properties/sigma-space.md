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

σ-spaces are the [regular Hausdorff](../theorems/sigma-space-implies-regular-hausdorff.md) spaces with a [σ-locally finite network](../theorems/sigma-space-implies-sigma-locally-finite-network.md). They generalise [metrizable](metrizable.md), [cosmic](cosmic.md) and [Moore](moore-space.md) spaces, and also the [$\aleph$-spaces](aleph-space.md). Closed sets in a σ-space are [$G_\delta$ sets](gdelta-space.md). The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is a regular Hausdorff $G_\delta$ space that is not a σ-space.
