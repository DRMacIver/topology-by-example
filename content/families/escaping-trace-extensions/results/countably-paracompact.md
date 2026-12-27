---
name: 'Countable paracompactness and countable compactness'
order: 22
status: lean
lean: TopologyByExample.EscapingTraces.Data.countably_compact_iff_countably_paracompact
---
## Statement

The extension $Y$ is [countably compact](../../../properties/countably-compact.md)
if and only if it is [countably paracompact](../../../properties/countably-paracompact.md).

## Proof

*From countable paracompactness.* For any countable open cover,
a locally finite open refinement has
[only finitely many nonempty members](finite.md).
Taking a member of the original cover above each one gives a finite subcover.

*From countable compactness.* Every countable open cover has a finite
subcover, itself a locally finite refinement. $\blacksquare$
