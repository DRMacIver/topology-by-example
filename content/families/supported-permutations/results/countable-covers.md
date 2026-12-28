---
name: 'Disjoint refinements of countable covers'
order: 28
status: lean
lean: TopologyByExample.PointwisePerm.Data.countable_partition
---
## Statement

Every countable open cover of $\operatorname{Count}(I)$ has a
refinement that is a partition into open sets.

## Proof

List the cover as $(U_n)$, repeating each member infinitely often.
At stage $n$, in each cylinder $C$ not contained in any member
of the cover, choose a point of $C\setminus U_n$. Use that point
for both choices in the [successive partitions](scheduled-cells.md).
In cylinders already contained in cover members take any point
of the cylinder.

On the branch through each $g$, a cell must eventually lie in a
cover member. Otherwise the chosen points converge, yet they miss
a fixed cover member containing the limit at infinitely many stages.
Keep the first such cell along each branch. Since the partitions
refine one another these cells are pairwise disjoint or equal,
and together they cover the group. $\blacksquare$
