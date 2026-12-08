---
name: Cantor space with two origins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorTwoOriginsSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: Cantor space with two origins
---
## Definition

The quotient of two disjoint copies of the Cantor space $\{0, 1\}^{\mathbb{N}}$ obtained by identifying every point other than the constant zero sequence $0^{\infty}$ with its counterpart in the other copy. Equivalently, it is the Cantor space $\{0, 1\}^{\mathbb{N}}$ with an additional point $0'$ whose basic open neighbourhoods are $(U \setminus \{0^{\infty}\}) \cup \{0'\}$ as $U$ ranges over clopen neighbourhoods of $0^{\infty}$.

## Description

Each of the two copies of the Cantor space embeds as a compact open subset, so the space is [T₁](t1.md), [compact](compact.md), [sober](sober.md), [second countable](second-countable.md), and has a [base of compact open sets](compact-open-basis.md), hence is locally compact and a Baire space. However, the intersection of the two compact open Cantor copies is $\{0, 1\}^{\mathbb{N}} \setminus \{0^{\infty}\}$, which is not compact, so the space is [not coherent](coherent.md). It is therefore [not KC](../../properties/kc-space.md), [not zero-dimensional](zero-dimensional.md), [not Noetherian](noetherian.md), [not a C-space](c-space.md), and [uncountable](countable.md).
