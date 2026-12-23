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

[Paracompactness](paracompact.md) is inherited by closed subspaces but not by arbitrary subspaces, so hereditary paracompactness captures the spaces in which locally finite open refinements exist on every subspace. Every [metrizable](metrizable.md) space and every [hereditarily Lindelöf](hereditarily-lindelof.md) regular space is hereditarily paracompact, and every [$T_2$](t2.md) hereditarily paracompact space is [hereditarily collectionwise normal](hereditarily-collectionwise-normal.md). The property is particularly useful when studying subspaces of non-metrizable spaces such as the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md).
