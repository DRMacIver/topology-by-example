---
name: Two isolated points and an indiscrete pair
aliases: []
construction:
  operator: sum
  args: [finite-discrete, indiscrete-pair]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "Bool ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.IsolatedAndIndiscretePairs
forms:
  subject: the sum of a discrete pair and an indiscrete pair
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of a
[discrete pair](../finite-discrete/index.md) $\{a,b\}$ and an
[indiscrete pair](../indiscrete-pair/index.md) $\{c,d\}$.
The open sets are all unions of the three blocks $\{a\}$, $\{b\}$
and $\{c,d\}$.

## Description

The space is [strongly locally homogeneous](strongly-locally-homogeneous.md)
and its [homeomorphism group is abelian](abelian-homeomorphism-group.md).
With [four points](at-least-four-points.md) it attains the
[upper bound](../../theorems/slh-abelian-at-most-four.md) for spaces
with these two properties.
