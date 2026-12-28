---
name: Superconnectedness of a two-pole extension
kind: transfer
operator: two-pole-extension
clauses:
  - [result.superconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.superconnected
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of a
nonempty space is [superconnected](../properties/superconnected.md).

## Proof

Every nonempty open set meets the original space $X$, since an
open set containing either pole contains all of $X$. Thus every
neighbourhood of either pole meets every nonempty open set. Both
poles belong to all the closures in question. $\blacksquare$
