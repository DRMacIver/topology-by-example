---
name: "Lexicographic group of finitely supported integer functions on the countable ordinals"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.IntegerGroup.Space"
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle03
forms:
  subject: "the lexicographic group of finitely supported integer functions on the countable ordinals"
---
## Definition

The underlying set is the group of functions $f \colon \omega_1 \to \mathbb{Z}$ with finite support,
under pointwise addition. For distinct $f$ and $g$ write $f < g$ when $f(\alpha) < g(\alpha)$ at the
least ordinal $\alpha$ with $f(\alpha) \ne g(\alpha)$. The space carries the order topology of this
linear order.

## Description

The order is compatible with the group operation, so the space is a
[linearly orderable](linearly-orderable.md) [topological group](admits-topological-group-structure.md).
A neighbourhood of a point may prescribe its values on any countable initial segment of $\omega_1$,
so the space is a [P-space](p-space.md); it is also [Lindelöf](lindelof.md). Since any bound on the
coefficients can be exceeded beyond a countable segment, the space is
[meagre in itself](second-category.md).
