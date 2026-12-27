---
name: "A regular Gδ-diagonal in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) if and only if both summands do.

## Proof

In the square of the sum the two summand squares are clopen.
The diagonal of each summand is a regular Gδ set in the larger square,
by including its own summand square among the neighbourhoods.
Take all pairwise unions of neighbourhoods from the two families.
Their closures intersect in the union of the two diagonals, since
a point outside both misses some closure from each family.
Conversely, the inclusions are [continuous injections](continuous-injections-regular-gdelta-diagonal.md). $\blacksquare$
