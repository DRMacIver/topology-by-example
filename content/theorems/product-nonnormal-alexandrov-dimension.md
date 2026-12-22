---
name: A product of two nonnormal Alexandrov spaces has dimension at least three
kind: general
concerns: {properties: [normal, alexandrov, dim-at-most-one]}
status: lean
lean: TopologyByExample.ProductSeparation.normal_of_dimension_two
---
## Statement

If $X$ and $Y$ are [Alexandrov](../properties/alexandrov.md) spaces
and neither is [normal](../properties/normal.md), then
$X\times Y$ has covering dimension at least three.

## Proof

Take disjoint closed subsets $A_0,A_1$ of $X$ that admit no disjoint
open neighbourhoods. Their least open neighbourhoods intersect at
some $x$. The least open neighbourhood of $A_i$ is the union of the
least open neighbourhoods of its points, so the closure of $x$ meets
both $A_i$.

Likewise, there are disjoint closed subsets $B_0,B_1$ of $Y$ meeting
the closure of some $y$. The four closed sets $A_i\times B_j$ are
pairwise disjoint and each meets the closure of $(x,y)$. The
[bound from a point closure](dimension-closed-point-closure-bound.md)
gives the result.
