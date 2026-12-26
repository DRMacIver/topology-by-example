---
name: 'Countable bands give a common bound'
order: 19
status: lean
lean: TopologyByExample.ColumnSequences.Data.countableBands_profile
---
## Statement

If all sufficiently high levels in each column are finite, then each
column has a countable band over it. Countable bands over all columns
imply a common eventual bound on the heights.

## Proof

Above the given cutoff a band consists of a [countable column](columns.md)
and a countable union of finite levels.

Suppose $B_n(K_n,k(n))$ is countable for each $n$. Only countably
many labels $i$ have $h_i(n)>k(n)$ for at least one $n$. Their
heights have a common eventual bound $g$ by diagonalization. Enumerate
them and at $n$ take the largest height among the first $n$ entries,
using zero for the empty list. Now $\max(g(n),k(n))$ eventually
bounds all heights. $\blacksquare$
