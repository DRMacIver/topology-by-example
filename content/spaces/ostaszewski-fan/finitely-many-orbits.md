---
value: false
status: lean
lean: TopologyByExample.OstaszewskiFan.infinite_orbits
lean_proof: TopologyByExample.OstaszewskiFan.infinite_orbits required_pos_diamond
---
The fan is [not sequential](sequential.md), hence not first countable.
The base is [first countable](../ostaszewski-space/first-countable.md)
and totally disconnected, being [zero-dimensional](../ostaszewski-space/zero-dimensional.md)
and [Hausdorff](../ostaszewski-space/t2.md). Thus finitely many orbits
of the fan would imply [finitely many orbits of the base](../../theorems/compact-fan-orbits.md).

Since the base is [scattered](../ostaszewski-space/scattered.md), it
would have [finite Cantor–Bendixson rank](../../theorems/scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank.md).
It also has countable extent, since
[countable compactness](../ostaszewski-space/countably-compact.md)
precludes even an infinite closed discrete subspace. It would therefore
be [Lindelöf](../../theorems/finite-cantor-bendixson-rank-countable-extent-implies-lindelof.md),
a [contradiction](../ostaszewski-space/lindelof.md). $\blacksquare$
