---
value: true
status: lean
lean: TopologyByExample.TightNovak.extremallyDisconnected
---
## Proof

Use $X,Y,D,V,W$ as in the [regularity argument](regular.md).
The two open sets $V$ in $Y$ and $W$ in $X$ have the same trace on $D$.
Each has the same closure as its trace in the corresponding topology,
and the trace is countable. Thus $\overline V^{\,Y}=\overline W^{\,X}$.
The latter is open in $X$ by
[extremal disconnectedness](../novak-space/extremally-disconnected.md),
hence open in $Y$.
