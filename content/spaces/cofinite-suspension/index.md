---
name: Cofinite naturals with two excluded points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteSuspension.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the cofinite naturals with two excluded points
---
## Definition

Adjoin two points $a,b$ to the [cofinite naturals](../cofinite-naturals/index.md)
$D$. The open sets of $X=D\cup\{a,b\}$ are the empty set, the cofinite
subsets of $D$, and the supersets of $D$. These sets are closed under
arbitrary unions and finite intersections. Each of $a$ and $b$ has a
smallest open neighbourhood consisting of itself and $D$.

## Description

The space is [Noetherian](noetherian.md), [hyperconnected](hyperconnected.md)
and [path connected](path-connected.md). The smallest open
neighbourhoods of $a$ and $b$ are path connected, but their overlap $D$ has only
singleton path components. This gives
[infinitely generated first homology](results/first-homology.md)
and consequently an [infinitely generated fundamental group](finitely-generated-fundamental-group.md).
