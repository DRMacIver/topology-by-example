---
name: Upper-set topology on the natural numbers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NatUpperSpace
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the upper-set topology on the natural numbers
---
## Definition

The set $\mathbb{N}$ of natural numbers equipped with the Alexandrov upper-set topology of the usual order $\le$: the nonempty open sets are precisely the upward rays $\uparrow n = \{k \in \mathbb{N} : n \le k\}$ for $n \in \mathbb{N}$.

## Description

This space is [Alexandrov](alexandrov.md) and [Noetherian](noetherian.md), since every strictly ascending chain of open sets is finite, and is [countable](countable.md) and [not finite](finite.md). Because the upward chain $0 < 1 < 2 < \dots$ has no upper bound in $\mathbb{N}$, it is [not a d-space](d-space.md), and therefore neither well-filtered nor sober. Its open sets nevertheless coincide with the Scott-open sets of the usual order, so it carries its [Scott topology](scott.md), while the countable family of dense open rays $\uparrow n$ has empty intersection, making it [not Baire](baire.md). It is [T₀](t0.md) and [not T₁](t1.md).
