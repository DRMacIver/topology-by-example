---
name: Cosmic
aliases: []
role: secondary
cross_ids:
  pi-base: P000074
lean: (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X
lean_invariant: TopologyByExample.Networks.Cosmic.invariant
forms:
  adjective: cosmic
  predicate: is cosmic
  negation: is not cosmic
  plural: are cosmic
  plural_negation: are not cosmic
---
## Definition

A space $X$ is **cosmic** if it is [regular Hausdorff](regular-hausdorff.md) and has a [countable network](countable-network.md).

## Motivation

Cosmic spaces are precisely the regular continuous images of [separable](separable.md) [metrizable](metrizable.md) spaces, providing a natural generalisation of [second countable](second-countable.md) regular spaces. Every cosmic space is [hereditarily Lindelöf](hereditarily-lindelof.md) and [hereditarily separable](hereditarily-separable.md), and the class is closed under countable products, subspaces, and continuous regular images, making it useful in function-space topology.
