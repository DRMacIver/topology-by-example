---
value: true
status: lean
lean: TopologyByExample.BlockShiftLabels.coherent
---
A convergent ultrafilter upstairs contains a label test. As in
the [compactness argument](locally-compact.md), it concentrates
on one level with a finite alphabet. Take its limit $w$ in the
product of discrete alphabets on that level. A label test holds
at $w$ exactly when it belongs to the ultrafilter. Thus $w$ is
a limit in $E$ specialising to every other limit there.

Suppose an ultrafilter on $X$ has limits $x,y$. Lift it in a
[sheet](t0.md) through a representative of $x$. The lifted
ultrafilter converges to this representative and concentrates
on words with labels in a fixed finite set. Pick an occupied
slot of a representative of $y$. Its occupancy defines an open
neighbourhood of $y$ downstairs. Hence the lifted ultrafilter
selects a single label at this slot. The corresponding sheet
contains a representative of $y$, which must be a limit of
the lift by the chart homeomorphism.

Projecting the limit $w$ constructed above gives a limit
specialising to both $x$ and $y$. The
[directed-limit criterion](../../theorems/coherent-directed-limits.md)
gives coherence. $\blacksquare$
