---
value: true
status: lean
lean: TopologyByExample.PairedMoore.hurewicz
---
Let $(\mathcal U_n)$ be a sequence of open covers of the sum.
Use the [countable projection argument](rothberger.md) on each summand.
For each $n$, refine the trace of $\mathcal U_n$ there by basic open
cylinders depending on finitely many coordinates. Take a countable
subcover by these cylinders. The coordinates used for all $n$ together
are bounded by a countable ordinal $\delta$.

On each summand only countably many restrictions of points to
$[0,\delta]$ occur. List one representative for each restriction.
In round $n$ take the first $n$ representatives from each summand.
For each of them choose a cylinder of the corresponding subcover
containing it and a member of $\mathcal U_n$ containing that cylinder.

Each point agrees on $[0,\delta]$ with a fixed representative. In all
sufficiently late rounds that representative is among those considered,
so the point belongs to its chosen cylinder. These finite selections
therefore [cover each point eventually](../../theorems/hurewicz-indexed-selections.md).
$\blacksquare$
