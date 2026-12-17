---
name: 'Ordered space $\omega_1 + 1 + \omega^*$'
aliases: ['$\omega_1 + 1 + \omega^*$', 'closed ordinal space $[0, \omega_1]$ followed by a reversed copy of $\omega$']
cross_ids:
  pi-base: S000141
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OmegaOnePlusOnePlusReverseOmega"
  module: TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
forms:
  subject: 'the ordered space $\omega_1 + 1 + \omega^*$'
---
## Definition

Write $\omega^*$ for the natural numbers in reverse order, $\cdots < 2 < 1 < 0$. The linear order
$\omega_1 + 1 + \omega^*$ consists of the ordinals up to and including the first uncountable ordinal
$\omega_1$, followed by a copy of $\omega^*$: every ordinal $\alpha \le \omega_1$ lies below every
point $n^*$ of the copy, and the points of the copy are ordered by $m^* < n^*$ when $n < m$. The space carries
the order topology of this order.

So the points of $\omega^*$ decrease towards $\omega_1$ from above: $\omega_1$ has no immediate
successor, and $0^*$ is the greatest point. The ordinals below $\omega_1$ have their usual
neighbourhoods; a neighbourhood base at $\omega_1$ consists of the intervals
$(\alpha, n^*) = \{x : \alpha < x < n^*\}$ with $\alpha < \omega_1$ and $n \in \mathbb{N}$.

## Description

The order is complete: every set has a least upper bound, the greatest point of $\omega^*$ it
contains if it meets $\omega^*$, and otherwise the supremum of its ordinals. So the space is
[completely linearly orderable](complete-linearly-orderable.md), and hence
[compact](../../theorems/complete-linearly-orderable-implies-compact.md). It
is [scattered](scattered.md). The intervals $(\alpha, \alpha + 1]$, for the countable ordinals
$\alpha$, are uncountably many disjoint nonempty open sets, so it does
[not satisfy the countable chain condition](countable-chain-condition.md).

The point $\omega_1$ is approached in two ways. From below, it lies in the closure of the countable
ordinals but is the limit of no sequence of them, so the space is [not sequential](sequential.md).
From above, [it is the limit of the sequence $0^*, 1^*, 2^*, \dots$](results/limit-from-above.md),
yet it has no countable neighbourhood base.
