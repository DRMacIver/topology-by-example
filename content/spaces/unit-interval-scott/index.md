---
name: Scott topology on the unit interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UnitIntervalScottSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the Scott topology on the unit interval
---
## Definition

The closed unit interval $[0, 1]$ equipped with the [Scott topology](../../glossary/scott-topology.md) of its usual linear order: the open sets are $\emptyset$, $[0, 1]$, and the open upper rays $(a, 1]$ for $a \in [0, 1)$.

## Description

As the canonical non-algebraic continuous lattice, $[0, 1]$ with its Scott topology is a [C-space](c-space.md) and a [d-space](d-space.md), hence sober, well-filtered, locally compact, and a Baire space. It is [compact](compact.md) (since $0$ lies only in the whole space), [coherent](coherent.md), and [second countable](second-countable.md), making it a stably compact continuous domain. However, the only nonempty compact open set is $[0, 1]$ itself, so it has [no base of compact open sets](compact-open-basis.md) and is neither a B-space nor Noetherian. It is [T₀](t0.md), [not $T_D$](t-d.md), and [uncountable](countable.md).
