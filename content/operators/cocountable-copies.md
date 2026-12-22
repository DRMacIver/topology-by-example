---
name: Cocountable copies
arity: 1
lean: TopologyByExample.CocountableCopies {arg1}
notation: 'E({arg1})'
phrase: the cocountable copies of {arg1}
---
## Definition

Take a central copy of $X$ and an outer copy of $X$ for each real number,
all disjoint. Write $c(x)$ and $s_i(x)$ for the points corresponding to $x$
in the central copy and in outer copy $i$. In the space $E(X)$ of **cocountable
copies** a set $U$ is open if it satisfies three conditions.

* Its trace on each copy is open in $X$.
* If $c(x)\in U$, then $s_i(x)\in U$ for every $i$.
* If $U$ meets the central copy, it contains all but countably many of the
  outer copies in their entirety.

The conditions hold for the empty set and the whole space. They are preserved
by unions and finite intersections, since at a central point of an intersection
we need only combine finitely many countable sets of exceptions.

## Notes

The projection forgetting the index is
[continuous on separable subspaces](../theorems/cocountable-copies-projection.md).
The central inclusion preserves
[fundamental groups](../theorems/cocountable-copies-fundamental-groups.md)
and [singular homology](../theorems/cocountable-copies-homology.md).
An essential loop in $X$ gives an essential loop in
[every neighbourhood of the corresponding central point](../theorems/cocountable-copies-semilocally-simply-connected.md).
