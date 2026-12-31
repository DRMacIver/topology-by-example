---
name: 'Lower-set topology on $\omega^*+\omega_1$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LowerOmegaTail.Space
  module: TopologyByExample.Spaces.LowerOmegaTail
forms:
  subject: 'the lower-set topology on $\omega^*+\omega_1$'
---
## Definition

Put the natural numbers in reverse order, then place a copy
of the countable ordinals above all of them. On this order sum
$\omega^*+\omega_1$ take as open sets all lower sets, the sets that
contain every predecessor of each of their points. Thus
every point $x$ has a least open neighbourhood, the set of
all $y\le x$.

## Description

The left part is [countable and dense](separable.md). It has
no least point, so there is [no generic point](has-generic-point.md).
Since the space is [hereditarily connected](hereditarily-connected.md),
it has a [countable $\pi$-base](../../theorems/hereditarily-connected-separable-no-generic-countable-pi-weight.md)
and is [meagre in itself](../../theorems/hyperconnected-countable-pi-weight-second-category-generic.md).
The right part makes the space [uncountable](countable.md) while
preserving [local countability](locally-countable.md).
