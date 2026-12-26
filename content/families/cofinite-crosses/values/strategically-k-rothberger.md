---
property: strategically-k-rothberger
value: true
when: [countable-rows]
status: lean
lean: TopologyByExample.CofiniteCross.strategic
---
Fix a column $L$ and enumerate the rows. For each open set
containing $L$, list the [at most countably many columns](../results/missed-columns.md)
that it fails to contain.

On turn $n$, choose one member of the offered $k$-cover containing
$L$, the first $n$ rows and the first $n$ entries from the list for
each earlier choice. Use an entire list if it is shorter. This is
possible since the prescribed finite union of lines is
[compact](../results/compact-sets.md).

Every column is either covered on every turn or appears on the list
of some earlier choice and is covered on all sufficiently late turns.
The same eventual coverage holds for each row by the enumeration.
Any compact set is supported on finitely many lines, so every sufficiently
late choice contains the whole compact set. $\blacksquare$
