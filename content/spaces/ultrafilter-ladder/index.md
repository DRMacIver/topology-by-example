---
name: Countable ordinals with an ultrafilter on a ladder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CoveredLadder.Space true
  module: TopologyByExample.Spaces.CoveredLadder
forms:
  subject: the space of countable ordinals with an ultrafilter on a ladder
---
## Definition

Start with the space of [countable ordinals with stationary second
limits](../stationary-limits/index.md), with label function $\ell$.
Fix a ladder $L$ at a nonzero limit ordinal $a<\omega_1$ and a free
ultrafilter $\mathcal U$ on $\mathbb N$. Put $D=L(\mathbb N)$ and
$P=\{a,\ell(a)\}$.

Keep the empty set and those old open sets $U$ for which
$L^{-1}(U)\in\mathcal U$. This is a topology since filters are
closed under finite intersections and taking supersets. It contains
the [topology using the cofinite filter](../cofinite-ladder/index.md)
on the same ladder
because $\mathcal U$ contains all cofinite sets.

## Description

The space is [compact](compact.md) with
[closed retracts](closed-retracts.md). Yet
[compact Hausdorff domains do not detect closedness](k2-space.md).
The obstruction comes from splitting any infinite set of indices
into two infinite parts, at least one of which lies outside
$\mathcal U$.
