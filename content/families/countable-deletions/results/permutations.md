---
name: 'A countably infinite open set gives permutations'
order: 19
status: lean
lean: TopologyByExample.CountableDeletion.countable_open_actions
---
## Statement

If $X$ has a countably infinite open subset, the homeomorphism group
of $X'$ is uncountable and nonabelian, has an element of infinite order
and has [nontrivial point stabilizers](../../../properties/nontrivial-point-stabilizers.md).

## Proof

Let $A$ be such a subset. In $X'$ it is open and
[all its subsets are closed](../values/countable-sets-closed.md),
so it is clopen and discrete. Any permutation of $A$ extends to a
homeomorphism fixing every point outside $A$.

Swap disjoint pairs of points of $A$ independently for uncountably
many choices of homeomorphism. Two transpositions sharing exactly one
point do not commute. Index $A$ by $\mathbb Z$ and shift by one for
a homeomorphism of infinite order. To fix any given point of $X'$,
swap two other points of $A$. $\blacksquare$
