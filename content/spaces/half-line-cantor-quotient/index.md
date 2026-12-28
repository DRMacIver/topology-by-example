---
name: A Cantor quotient of the half-line remainder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HalfLineCantorQuotient.Space
  module: TopologyByExample.Spaces.HalfLineCantorQuotient
forms:
  subject: the Cantor quotient of the half-line remainder
---
## Definition

Let $H^*$ be the [Stone–Čech remainder of the half-line](../beta-half-line-remainder/index.md)
and put $B = \beta\mathbb{N}$. Fix an embedding $e:B\to H^*$, which
[exists](../../theorems/f-space-compact-t2-infinite-implies-contains-beta-nat.md)
because $H^*$ is an infinite compact Hausdorff F-space.

Let $T=B\times 2^{\mathbb{N}}$. Both [$B$](../stone-cech-naturals/separable.md)
and the [Cantor set](../cantor-set/index.md) are separable, so we may fix
a sequence in $T$ with dense range. Regard it as a map from the discrete
space $\mathbb{N}$ and let $g:B\to T$ be its
[Stone–Čech extension](../../glossary/stone-cech-compactification.md).
This map is onto since its compact image contains the dense sequence.

Form the quotient $q:H^*\to Q$ by identifying $e(a)$ with $e(b)$
whenever $g(a)=g(b)$ and making no other identifications.

## Description

The quotient is [compact](compact.md), [Hausdorff](t2.md) and
[connected](connected.md). It is an [almost P-space](almost-p-space.md)
containing copies of the [Cantor set](contains-cantor-set.md) and
[$\beta\mathbb{N}$](contains-beta-nat.md). It is
[not sequentially pseudocompact](sequentially-pseudocompact.md).
