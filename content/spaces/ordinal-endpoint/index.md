---
name: The countable ordinals with an endpoint approached through isolated ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalEndpoint.Point
  module: TopologyByExample.Spaces.OrdinalEndpoint
forms:
  subject: the ordinal space with an endpoint approached through isolated ordinals
---
## Definition

Adjoin a point $p$ to the [countable ordinals](../omega-one/index.md)
$\omega_1$ with the order topology. Keep $\omega_1$ open and give
$p$ the neighbourhood base
$$
\{p\}\cup\{\beta>\alpha:\beta\text{ is a successor ordinal}\},
\qquad \alpha<\omega_1.
$$
The ordinal part of each of these sets is open, since successors
are isolated. Intersecting two of the sets amounts to taking the
larger bound.

## Description

A neighbourhood of $p$ can omit every limit ordinal, but its closure
contains an entire tail. This gives [H-closedness](h-closed.md).
The space is [ω-bounded](omega-bounded.md), yet all its
[compact subsets are countable](compact-sets-countable.md).
At $p$ it [fails countable tightness](countable-tightness.md).
