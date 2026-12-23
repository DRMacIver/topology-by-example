---
name: Hereditarily paracompact
aliases: [Totally paracompact]
role: secondary
cross_ids:
  pi-base: P000216
lean: TopologyByExample.HereditarilyParacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff
forms:
  adjective: hereditarily paracompact
  predicate: is hereditarily paracompact
  negation: is not hereditarily paracompact
  plural: are hereditarily paracompact
  plural_negation: are not hereditarily paracompact
---
## Definition

A space $X$ is **hereditarily paracompact** if every subspace of $X$ is
[paracompact](paracompact.md).

## Motivation

A subspace of a [paracompact](../theorems/hereditarily-paracompact-implies-paracompact.md) space need not be paracompact: the [Tychonoff plank](../spaces/tychonoff-plank/index.md) is compact Hausdorff but has subspaces that are not. Hereditary paracompactness holds in every [metrizable](../theorems/metrizable-implies-hereditarily-paracompact.md) space, and also in the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md), which is not metrizable. With the Hausdorff axiom it gives [hereditary collectionwise normality](../theorems/hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal.md).
