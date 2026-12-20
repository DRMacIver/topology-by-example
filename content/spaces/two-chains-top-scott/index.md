---
name: Two parallel chains with a top point (Scott topology)
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoChainsTopScottSpace
  module: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
forms:
  subject: the two parallel chains with a top point under the Scott topology
---
## Definition

The poset consisting of two incomparable copies of $\mathbb{N}$ below a single maximum
element $\top$, equipped with its [Scott topology](../../glossary/scott-topology.md).

## Description

Every open neighbourhood of $\top$ contains a tail of both chains, so this space is
[not a $C$-space](c-space.md) and [not $T_D$](t-d.md). It is [T₀](t0.md), a
[d-space](d-space.md), [sober](sober.md), a [Scott topology](scott.md),
[Noetherian](noetherian.md), [countable](countable.md), [not finite](finite.md),
[second-countable](second-countable.md) and [Baire](baire.md).
