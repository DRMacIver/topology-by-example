---
value: false
status: lean
lean: TopologyByExample.InterlockingInterval.not_finiteDimensional
---
For any $d\ge 0$ partition the generators $S_n$ by the residue of
$n-1$ modulo $d+2$. Take the union in each class to obtain an open
cover by $d+2$ sets. Each class is indispensable since $(n,n+1)$
meets only $S_n$ among the generators.

Every member of any open shrinking that still covers the space is
therefore nonempty. Each such member contains an
[initial interval](results/open-sets-contain-initial-intervals.md).
As there are finitely many, their intersection is nonempty. Thus
some point belongs to all $d+2$ members, ruling out covering
dimension at most $d$. $\blacksquare$
