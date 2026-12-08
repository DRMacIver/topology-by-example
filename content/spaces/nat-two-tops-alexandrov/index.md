---
name: Upper naturals with two incomparable top points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NatTwoTopsAlexSpace
  module: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
forms:
  subject: the upper naturals with two incomparable top points
---
## Definition

The Alexandrov space on $\mathbb{N} \cup \{a, b\}$, where $\mathbb{N}$ carries its
usual order and every natural number lies strictly below two incomparable maximal points $a$ and $b$.

## Description

This space is [T₀](t0.md), [Alexandrov](alexandrov.md), a [Scott topology](scott.md),
[Noetherian](noetherian.md), [countable](countable.md), [not finite](finite.md) and
[Baire](baire.md), while being [not a d-space](d-space.md) and [not $T_1$](t1.md).
