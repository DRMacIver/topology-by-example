---
name: 'Counting disjoint Julia continua'
status: lean
lean: TopologyByExample.countable_subcontinua_juliaSet
order: 19
when: [locally-connected]
---
## Statement

If $J_c$ is locally connected, every disjoint family of nondegenerate
subcontinua of $J_c$ is countable.

## Proof

For each positive integer $n$, only finitely many of these subcontinua
have diameter at least $1/n$ by [finite Suslinianity](finitely-suslinian.md).
Their union over $n$ accounts for every member of the family. $\blacksquare$
