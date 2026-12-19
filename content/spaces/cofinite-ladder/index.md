---
name: Countable ordinals with a universally convergent ladder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CoveredLadder.Space false
  module: TopologyByExample.Spaces.CoveredLadder
forms:
  subject: the space of countable ordinals with a universally convergent ladder
---
## Definition

Start with the space of [countable ordinals with stationary second
limits](../stationary-limits/index.md), whose label function is $\ell$.
Choose a nonzero limit ordinal $a<\omega_1$ and a ladder
$L:\mathbb N\to a$, a strictly increasing sequence with supremum $a$.
Write $D=L(\mathbb N)$.

Keep the empty set and those old open sets containing all but finitely
many points of $D$. These sets form a topology since the extra
condition on nonempty sets is preserved by enlarging sets and by finite
intersections. Thus $L$ converges to every point.

## Description

The space is [compact](compact.md) and [sequential](sequential.md),
with [closed retracts](closed-retracts.md).
Nevertheless, [compact Hausdorff subspaces do not detect closedness](k3-space.md).
Replacing the cofinite condition on $D$ by a
[free ultrafilter](../ultrafilter-ladder/index.md) makes even tests by
[continuous maps from compact Hausdorff spaces](../ultrafilter-ladder/k2-space.md)
insufficient.
