---
value: false
status: lean
lean: TopologyByExample.SpreadClosure.Tagged.not_locallyLindelof
---
Every nonempty open set contains a [slice](../../theorems/modified-layers-local-pi-bases.md)
$V_{\ge p}$ with $V$ nonempty open in the original $X$. Choose a
closed neighbourhood $C\subseteq V$ of some point in $V$. The points
of $C$ of label $p$ form an infinite countably compact subspace of
the original $X$. Indeed, each infinite subset has an accumulation
point with that label still in $C$, and every nonempty open set has
infinitely many points of each label by finite deletion.

If the slice lay in a Lindelöf subspace, that subspace would still
be Lindelöf in the original topology. The countably compact subset
would have [compact closure there](../../theorems/compact-trace-lindelof.md),
contradicting [anticompactness of $X$](../../theorems/small-subspaces-anticompact-extremally-disconnected.md). $\blacksquare$
