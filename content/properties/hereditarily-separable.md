---
name: Hereditarily separable
aliases: []
role: secondary
cross_ids:
  pi-base: P000180
lean: TopologyByExample.HereditarilySeparableSpace X
lean_invariant: TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff
forms:
  adjective: hereditarily separable
  predicate: is hereditarily separable
  negation: is not hereditarily separable
  plural: are hereditarily separable
  plural_negation: are not hereditarily separable
---
## Definition

A space $X$ is **hereditarily separable** if every subspace of $X$ is
[separable](separable.md).

## Motivation

A subspace of a [separable](../theorems/hereditarily-separable-implies-separable.md) space need not be separable: the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is separable but has an uncountable discrete subspace. Hereditary separability holds in every [second countable](../theorems/second-countable-implies-hereditarily-separable.md) space, and also in the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md). It implies [countable spread](../theorems/hereditarily-separable-implies-countable-spread.md) and [countable tightness](../theorems/hereditarily-separable-implies-countable-tightness.md).
