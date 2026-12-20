---
name: Scott topology on the power set of ℕ
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PowerNatScottSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the Scott topology on the power set of ℕ
---
## Definition

The power set $\mathcal{P}(\mathbb{N})$ ordered by inclusion and equipped with its [Scott topology](../../glossary/scott-topology.md), whose basic open sets are the [principal upper sets](../../glossary/specialisation-preorder.md) $\uparrow F = \{S \subseteq \mathbb{N} : F \subseteq S\}$ indexed by finite subsets $F \subseteq \mathbb{N}$.

## Description

This is the canonical uncountable second-countable algebraic lattice: it is a [B-space](b-space.md), a [d-space](d-space.md), [compact](compact.md), [coherent](coherent.md), and [second countable](second-countable.md), hence a spectral space (in fact an algebraic domain and a Baire space). Unlike $\omega + 1$, it is [uncountable](countable.md) and [not Noetherian](noetherian.md), as the ascending union of the open sets $\bigcup_{k < n} \uparrow \{k\}$ does not stabilise. Infinite subsets of $\mathbb{N}$ are suprema of their finite subsets, so the space is [not $T_D$](t-d.md).
