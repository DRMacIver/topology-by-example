---
name: 'Existence of countably compact ordinal trace extensions'
kind: general
concerns:
  properties: [countably-compact]
status: lean
lean: TopologyByExample.CompactTraces.countably_compact_iff
---
## Statement

There exists a [countably compact](../properties/countably-compact.md)
[ordinal trace extension](../families/ordinal-trace-extensions/index.md)
if and only if [$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).

## Proof

*From the tower number.* The
[initial Franklin–Rajagopalan example](ordinal-trace-initial.md)
has hitting traces and ordinary remainder, so is
[countably compact](../families/ordinal-trace-extensions/results/countably-compact.md).

*To the tower number.* A countably compact extension has
[hitting traces](../families/ordinal-trace-extensions/results/countably-compact.md).
Their [existence criterion](ordinal-trace-tower.md) applies. $\blacksquare$
