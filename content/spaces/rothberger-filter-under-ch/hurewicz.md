---
value: false
status: lean
lean: TopologyByExample.GapFilter.OneChoice.not_hurewicz
lean_proof: TopologyByExample.GapFilter.OneChoice.not_hurewicz required_pos_ch
---
For each $n$, the open sets $\{A:i\in A\}$ with $i\ge n$ cover the space
because the filter is proper and contains all cofinite sets.
Any finite selections in these covers give a bound $b(n)$ on the indices
used in round $n$. By the [choice of filter](index.md), some $A$ avoids
$[n,b(n)]$ for arbitrarily large $n$. This rules out the
[indexed Hurewicz property](../../theorems/hurewicz-indexed-selections.md). $\blacksquare$
