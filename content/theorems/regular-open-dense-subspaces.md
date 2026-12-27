---
name: "Counting regular open sets in dense subspaces"
kind: general
concerns: {properties: [countably-many-regular-open-sets]}
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.of_dense
---
## Statement

Suppose $f\colon X\to Y$ has dense range and induces the topology
of $X$. If $Y$ has [countably many regular open sets](../properties/countably-many-regular-open-sets.md),
then so does $X$. In particular this holds for dense subspaces.

## Proof

A disjoint family of nonempty open sets of $X$ consists of inverse
images of nonempty open sets of $Y$. The latter are pairwise disjoint,
since a nonempty intersection would meet the range of $f$. Thus the
family is finite by the [finite regular open algebra criterion](finite-regular-open-algebra.md),
which gives the conclusion. $\blacksquare$
