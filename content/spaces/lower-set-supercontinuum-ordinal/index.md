---
name: Lower-set topology on the successor of the continuum
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LowerOrdinal.nonempty
lean:
  type: TopologyByExample.LowerOrdinal.Space
  module: TopologyByExample.Spaces.LowerOrdinals
forms:
  subject: the lower-set topology on the successor of the continuum
---
## Definition

Let $\kappa=\mathfrak c^+$ be the least cardinal greater than the
continuum, identified with its initial ordinal. Take as open sets all
initial segments $[0,\alpha)$ for $\alpha\le\kappa$. Equivalently, a set
is open if it contains every predecessor of each of its points.

## Description

The open sets are well ordered by inclusion, so this space is
[Artinian](artinian.md). The least open neighbourhoods of different
points are distinct, giving [weight greater than the continuum](weight-at-most-c.md).
It is [hereditarily connected](hereditarily-connected.md) and
[Toronto](toronto.md), but [not Lindelöf](lindelof.md).
