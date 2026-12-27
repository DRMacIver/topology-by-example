---
name: 'Counting disjoint boundary continua'
status: lean
lean: TopologyByExample.MandelbrotBoundary.countable_subcontinua
order: 22
---
## Statement

Every disjoint family of nondegenerate subcontinua of $B$ is countable.

## Proof

Every member has positive diameter. For each positive integer $n$ only
finitely many have diameter at least $1/n$ by
[finite Suslinianity](finitely-suslinian.md). The union of these finite families
is the entire family. $\blacksquare$
