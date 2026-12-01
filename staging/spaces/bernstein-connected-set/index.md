---
name: Bernstein's connected set
cross_ids:
  steen-seebach: [124]
  pi-base: S000121
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinPlane.carrier
  module: TopologyByExample.Wip.BernsteinConnectedSet
forms:
  subject: Bernstein's connected set
---
## Definition

Enumerate all nondegenerate closed connected subsets of $\mathbb R^2$ as
$(C_\alpha)_{\alpha<\mathfrak c}$. Recursively choose distinct points
$a_\alpha,b_\alpha\in C_\alpha$ outside
$\{a_\beta,b_\beta:\beta<\alpha\}$. Each $C_\alpha$ has cardinality
$\mathfrak c$, whereas fewer than $\mathfrak c$ points have been chosen at
any earlier stage, so these choices are possible.

Let $A=\{a_\alpha:\alpha<\mathfrak c\}$, with the subspace topology
inherited from the Euclidean plane.

## Description

The space is [connected](connected.md) and
[totally path disconnected](totally-path-disconnected.md).
It is [metrizable](metrizable.md) and [second countable](second-countable.md),
but [no point has a compact neighbourhood](weakly-locally-compact.md).
