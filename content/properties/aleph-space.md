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

A [metrizable](metrizable.md) space has a [σ-locally finite base](../theorems/metrizable-implies-sigma-locally-finite-base.md). An $\aleph$-space is a [regular Hausdorff](regular-hausdorff.md) space with a family of the same kind in which the members need not be open, but must still approximate every compact set inside every open set containing it. The class contains the metrizable spaces and the [$\aleph_0$-spaces](aleph-zero-space.md), and is contained in the class of [σ-spaces](sigma-space.md). The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is a σ-space that is not an $\aleph$-space.
