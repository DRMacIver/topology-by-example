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

A cosmic space is a [regular Hausdorff](regular-hausdorff.md) space with a [countable network](countable-network.md). Such spaces retain many consequences of a countable base: every cosmic space is [hereditarily Lindelöf](hereditarily-lindelof.md) and [hereditarily separable](hereditarily-separable.md). They need not be [second countable](second-countable.md), nor even first countable, as the [Arens–Fort space](../spaces/arens-fort-space/index.md) shows. The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) has both hereditary properties but is not cosmic.
