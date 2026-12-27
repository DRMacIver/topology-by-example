---
property: meta-lindelof
when: [infinite, separable-fibre]
value: false
status: lean
lean: TopologyByExample.SplitSequences.Data.not_metaLindelof
lean_proof: 'TopologyByExample.SplitSequences.Data.not_metaLindelof M'
---
Choose distinct rows $x_i$ and a countable dense set in
each cell of these rows. The countable union has all the limits
from the [binary construction](../results/binary.md) in its closure,
since every corresponding tail contains a nonempty open patch
in one of those cells. These limits are part of the
[closed discrete set of special points](../results/special.md).
This contradicts the [countability of such traces](../../../theorems/meta-lindelof-closed-discrete-trace.md)
in a meta-Lindelöf space. $\blacksquare$
