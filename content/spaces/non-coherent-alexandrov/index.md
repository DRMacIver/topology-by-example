---
name: Non-coherent compact sober Alexandrov space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NonCoherentAlexandrovSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the non-coherent compact sober Alexandrov space
---
## Definition

The countable poset $\{a, b\} \cup \mathbb{N}$ in which $a$ and $b$ are incomparable minimal elements below every $n \in \mathbb{N}$ and $\mathbb{N}$ is an antichain, equipped with its Alexandrov upper-set topology.

## Description

This space is a finite-height [Alexandrov](alexandrov.md) poset with two minimal elements $a$ and $b$, so it is [T₀](t0.md), [compact](compact.md), [countable](countable.md), [not finite](finite.md), and a [d-space](d-space.md) (hence sober, well-filtered, a B-space, locally compact, endowed with its Scott topology, second countable, and Baire). However, the compact open principal upper sets $\uparrow a = \{a\} \cup \mathbb{N}$ and $\uparrow b = \{b\} \cup \mathbb{N}$ intersect in the infinite discrete subspace $\mathbb{N}$, which is not compact; thus the space is [not coherent](coherent.md) and therefore not Noetherian. It is [not T₁](t1.md).
