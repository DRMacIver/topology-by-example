---
name: 'A refinement test for the Pytkeev property'
order: 5
status: lean
lean: TopologyByExample.IdealPoint.System.pytkeev_iff
---
## Statement

The space has the [Pytkeev property](../../../properties/pytkeev.md)
if and only if every positive $A$ contains a sequence of infinite
subsets $B_n$ such that every small set misses some $B_n$.

## Proof

Only $p$ can belong to the closure of a set which omits it.
Such a set of labels is [positive](closure.md), and $B_n$ lies in
the neighbourhood omitting $S$ exactly when $B_n\cap S=\varnothing$. $\blacksquare$
