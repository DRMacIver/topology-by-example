---
name: Three zero-dimensional pieces in a product of ordered spaces
kind: general
concerns: {properties: [linearly-orderable, first-countable, countable-dimensional, zero-dimensional]}
status: lean
lean: TopologyByExample.ChartGood.ordered_pieces
---
## Statement

Let $X$ and $Y$ be densely ordered without endpoints, each with its
[order topology](../properties/linearly-orderable.md). Suppose both
are [first countable](../properties/first-countable.md). Then
$X\times Y$ is the union of three
[zero-dimensional](../properties/zero-dimensional.md) subspaces.

## Proof

Each factor is Hausdorff, first countable and has no isolated points.
The [dense splitting theorem](crowded-t-d-countable-pi-character-imply-omega-resolvable.md)
gives three pairwise disjoint dense sets $A_0,A_1,A_2$ in $X$ and
three pairwise disjoint dense sets $B_0,B_1,B_2$ in $Y$.

The complement of a dense set in either order is zero-dimensional.
Indeed the traces of intervals with endpoints in the omitted dense
set are clopen and form a basis. Hence each
$(X\setminus A_i)\times(Y\setminus B_i)$ is zero-dimensional.
These three products cover, since each coordinate can exclude at
most one index. $\blacksquare$
