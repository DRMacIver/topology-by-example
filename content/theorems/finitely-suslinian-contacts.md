---
name: 'Allowing one point of contact in finitely Suslinian spaces'
kind: general
concerns: {properties: [compact, connected, metrizable, finite]}
status: lean
lean: TopologyByExample.IsFinitelySuslinian.finite_of_pairwise_subsingleton_inter
---
## Statement

Let $S$ be a finitely Suslinian metric space, so for each $r>0$ every
disjoint family of subcontinua of diameter at least $r$ is finite.
The same conclusion holds if each pair of distinct members may meet
in at most one point.

## Proof

Suppose there were an infinite family $(K_i)$ of such subcontinua.
In each $K_i$ choose [disjoint subcontinua](two-large-subcontinua.md)
$A_i,B_i$ of diameter at least $r/3$. Colour pairs of indices according
as the two $A$'s meet or miss each other. Restrict to an
[infinite set of indices of one colour](infinite-homogeneous-pairs.md).

If the $A$'s are pairwise disjoint we have a contradiction. Otherwise
each pair of $A$'s already uses the unique possible point of contact
of the corresponding $K$'s. The $B$'s are then pairwise disjoint,
again a contradiction. $\blacksquare$
