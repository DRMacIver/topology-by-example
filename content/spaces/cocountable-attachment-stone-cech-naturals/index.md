---
name: Cocountable attachment to the Stone–Čech compactification of the naturals
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableAttachment.WithBeta
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the cocountable attachment to the Stone–Čech compactification of the naturals
---
## Definition

The underlying set is the disjoint union $X = \beta\mathbb{N} \sqcup \mathbb{R}$. A set $U \subseteq X$ is open when $U \cap \beta\mathbb{N}$ is open in the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md) and, if $U$ is nonempty, $\mathbb{R} \setminus U$ is countable.

## Description

The space $\beta\mathbb{N}$ is a closed subspace, so the space [contains $\beta\mathbb{N}$](contains-beta-nat.md). Every nonempty open set contains all but countably many real points, so the space is [hyperconnected](hyperconnected.md), while its square is a [KC space](kc-square.md).
