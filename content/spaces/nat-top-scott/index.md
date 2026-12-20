---
name: Scott topology on ω + 1
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NatTopScottSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the Scott topology on ω + 1
---
## Definition

The ordinal $\omega + 1 = \mathbb{N} \cup \{\top\}$ equipped with the [Scott topology](../../glossary/scott-topology.md) of its usual linear order: the nonempty open sets are the upward rays $\uparrow n = \{k \in \mathbb{N} : n \le k\} \cup \{\top\}$ for $n \in \mathbb{N}$.

## Description

Adjoining a top element $\top$ turns $\mathbb{N}$ into a countable [algebraic dcpo](../../glossary/dcpo.md), so this space is a [B-space](b-space.md) and a [d-space](d-space.md), hence sober, well-filtered, locally compact, and endowed with its [Scott topology](../../glossary/scott-topology.md). It is [Noetherian](noetherian.md) and [countable](countable.md), yet [not finite](finite.md). Because $\top$ is the supremum of $\mathbb{N}$ and $\{\top\}$ is not open, the space is [not $T_D$](t-d.md), hence neither Alexandrov nor T₁. Every nonempty open set contains $\top$, so it is a Baire space.
