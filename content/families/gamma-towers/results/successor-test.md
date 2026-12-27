---
name: 'Normality on successors'
order: 9
status: lean
lean: TopologyByExample.GammaTowers.Chain.normal_of_splits
---
## Statement

If every two families of basic intervals with disjoint unions
have a separator, the successor subspace is normal.

## Proof

In particular take families of singleton intervals $(i,i+1]$.
An arbitrary partition of the indices gives disjoint unions,
so the separator almost contains each $E_i$ on one side and
almost misses each $E_i$ on the other. This is the
[normality criterion](../../psi-spaces/results/normality.md)
for the [successor subspace](successors.md). $\blacksquare$
