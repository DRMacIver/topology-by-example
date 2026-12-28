---
name: 'Two countable dense homogeneous colours'
order: 18
axioms: [ch]
status: lean
lean: TopologyByExample.CDHBernstein.cdh_partition
---
## Statement

Under [CH](../../../axioms/ch.md), every nontrivial separable real
Banach space admits a partition into two countable dense homogeneous
Bernstein sets.

## Proof

Take the [partition with ambient matches](ambient-partition.md).
On each colour, [restriction of the matches](../values/countable-dense-homogeneous.md)
gives countable dense homogeneity. $\blacksquare$
