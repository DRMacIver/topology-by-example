---
value: true
status: lean
lean: instance
---
Let $x$ lie in the closure of each of the sets $S_0,S_1,\dots$. We show that there are points $x_n\in S_n$ with $x_n\to x$. The space $X$ [has this property](../gap-sheets-two-apices/results/sequences-from-sets.md), as an open subspace of the space with two apices. Hence so has $X'=X\sqcup\{*\}$, where $*$ is isolated. The sets $X$ and $\{*\}$ are open in $X'$, and neither contains both ends of an edge. So the property passes to the graph by the theorem on [sequences in graphs with metric edges](../../theorems/metric-edge-graph-sequences.md). If all sets $S_n$ are equal to one set $S$ with $x\in\overline S$, this gives a sequence in $S$ that converges to $x$. $\blacksquare$
