---
name: 'The separable carriers and their markers'
order: 13
status: lean
lean: TopologyByExample.TwinPatches.Forest.Marked.large_core
---
## Statement

In each construction there is a countable set of isolated
points whose closure contains a discrete subspace of size
$\mathfrak c$. Its closure is therefore a separable closed
carrier of size $\mathfrak c$.

## Proof

Take a countable dense subset of the [reserved codes](reserve.md)
in their relative Cantor topology. Use the points over this sample
with second coordinate $0$ to form a countable set $E$. For each
$t\in C$ take the request with every row listing $E$ and with
every label equal to $t$. Its target contains all the reserved
codes, so the request is eligible. Different $t$ give different
requests, hence distinct new apex codes.

Mark the first twin at each resulting apex. Its children all lie
in $E$, even after the [change of binary coordinates](recolour.md).
The children converge to that twin, which consequently belongs to
$\overline E$. The [recursive formula](patches.md) shows that
the patch of each marked twin contains only that twin and points
of $E$, since each child has a singleton patch. No marked point
is reserved, so the marks form a discrete subspace of size
$\mathfrak c$. The ambient set itself has that cardinality, giving
the size of $\overline E$. $\blacksquare$
