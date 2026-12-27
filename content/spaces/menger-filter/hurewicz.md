---
value: false
status: lean
lean: TopologyByExample.GapFilter.FiniteChoice.not_hurewicz
---
In round $n$ use the open sets $U_i=\{A:i\in A\}$ for $i\ge n$.
These cover because every member of the filter meets the cofinite tail.
Given finite selections, let $b(n)$ bound the indices used in round $n$.
By the [gap property](../../theorems/gap-filter-finite-selections.md)
some filter member $A$ avoids $[n,b(n)]$ for arbitrarily large $n$.
The selections miss $A$ in all these rounds, contradicting
[eventual coverage](../../theorems/hurewicz-indexed-selections.md). $\blacksquare$
