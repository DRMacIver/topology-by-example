---
value: true
status: lean
lean: TopologyByExample.CountableTraces.countablyPracompact
---
Use the [dense set](dense-isolated-points.md) $D$. Let $(x_n)$
be a sequence in $D$. The whole Katětov extension is
[quasi-H-closed](../../theorems/katetov-extension-quasi-h-closed.md),
hence [feebly compact](../../theorems/quasi-h-closed-implies-feebly-compact.md).
Apply feeble compactness to the open singletons $\{x_n\}$ to get
a cluster point of the sequence.

If this point is an ultrafilter $p$, then the range of the sequence
belongs to $p$. Otherwise the complement of the range, together with
$p$, would be a neighbourhood missing every term. Thus $p$ contains a
countable set. In either case the cluster point belongs to the subspace
and remains a cluster point there. $\blacksquare$
