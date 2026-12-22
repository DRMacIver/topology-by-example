---
value: false
status: lean
lean: TopologyByExample.MarkedGraph.Double.not_locallyPathConnected
lean_proof: "TopologyByExample.MarkedGraph.Double.not_locallyPathConnected 3"
---
Delete $1$ and $3$ to obtain an open set $U$. Every path in $U$
is [continuous in the ordinary graph](../../theorems/marked-coarsening-probes.md).
There the open edge from $1$ to $3$ is clopen relative to $U$,
since both endpoints have been deleted. Thus the path component
of $0$ in $U$ misses an uncountable set. It cannot be open, since
$0$ is marked. $\blacksquare$
