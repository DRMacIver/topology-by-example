---
name: "Counting regular open sets in open subspaces"
kind: general
concerns: {properties: [countably-many-regular-open-sets]}
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.of_open
---
## Statement

Every open subspace of a space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
also has countably many regular open sets.

## Proof

Open sets of the subspace are open in the whole space, where any
pairwise disjoint family of nonempty open sets is finite. Now use the
[finite regular open algebra criterion](finite-regular-open-algebra.md). $\blacksquare$
