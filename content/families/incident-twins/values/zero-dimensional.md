---
property: zero-dimensional
value: true
status: lean
lean: TopologyByExample.IncidentTwins.Graph.clopen_basis
lean_proof: 'TopologyByExample.IncidentTwins.Graph.clopen_basis G'
---
Let $U$ be an open neighbourhood of $x\in K$ in $X$. Inside
$U\cap K$ choose a [clopen cut](../../isolated-twin-deletions/results/cuts.md)
$T$ at $x$. The closure of $p[T]$ is contained in the
[compact projection](../../paired-cantor-patches/results/sheets.md)
of the ambient patch, which is countable. Thus the
[clopen lifting criterion](../results/lifting.md) gives a clopen
set with trace $T$ avoiding the closed set $X\setminus U$.
At vertices use the clopen singletons. $\blacksquare$
