---
name: Uncountable cofinite-plus-generic spectrum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpecRealSpace
  module: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
forms:
  subject: the uncountable cofinite-plus-generic spectrum
---
## Definition

The set $\mathbb{R} \cup \{\eta\}$ equipped with the Zariski-type topology whose
nonempty open sets are the cofinite subsets containing the generic point $\eta$.

## Description

This space is [T₀](t0.md), [sober](sober.md), [Noetherian](noetherian.md) and
[Baire](baire.md), while being [not countable](countable.md), [not finite](finite.md),
[not first-countable](first-countable.md), [not a $C$-space](c-space.md),
[not a Scott topology](scott.md) and [not $T_D$](t-d.md).
