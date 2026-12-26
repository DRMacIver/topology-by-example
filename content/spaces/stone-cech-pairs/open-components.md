---
value: false
status: lean
lean: TopologyByExample.StoneCechPairs.not_openComponents
---
The [continuous projection](results/projection.md) sends every connected
component to a singleton. Indeed, two distinct ultrafilters are separated
by a [clopen set](../stone-cech-naturals/index.md) determined by a subset
of $\mathbb N$ belonging to just one of them.

Thus for every $p\in Q$, the component of $p$ meets $Q$ in $\{p\}$.
If every component were open, $Q$ would be discrete. This contradicts
[compactness](../stone-cech-naturals/compact.md) since $Q$ contains
infinitely many principal ultrafilters. $\blacksquare$

Therefore $X$ does not have the
[Scott topology](../../theorems/scott-implies-open-components.md).
It cannot be a [$C$-space](../../theorems/c-space-implies-locally-connected.md),
since then it would be locally connected and hence have
[open components](../../theorems/locally-connected-implies-open-components.md).
This also rules out the [$B$-space property](../../theorems/b-space-implies-c-space.md).
