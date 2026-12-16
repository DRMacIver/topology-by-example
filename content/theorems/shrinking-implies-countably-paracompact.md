---
name: 'Shrinking spaces are countably paracompact'
kind: implication
hypotheses: [shrinking]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countably_paracompact_of_shrinking
cross_ids:
  pi-base: [T000543]
---
## Statement

Every shrinking space is countably paracompact.

## Proof

Given a countable open cover $(U_n)$, choose an open cover $(W_n)$
with $\overline{W_n}\subseteq U_n$ for each $n$. Remove from $U_n$
the closures of all $W_k$ with $k<n$. The remaining sets are open
and still cover the space, since each point lies in a first $U_n$.
The refinement is locally finite because $W_k$ misses every remaining
set with index greater than $k$.
$\blacksquare$
