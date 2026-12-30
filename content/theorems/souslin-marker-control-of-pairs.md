---
name: Countable selections on pairs with an early disagreement
kind: general
concerns: {properties: [hereditarily-lindelof, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveFree.pair_control
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-colours-realization.md)
with second-countable colour space $Y$, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
Write $b_x$ for the binary code and $q(x)$ for the colour.

For any family of open subsets of $X^2$ and any $i<\omega_1$
there are a countable subfamily and a level $\beta$ with the
following property. Suppose $(x,y)$ belongs to the original
union, both heights are at least $\beta$, and
$b_x(i)\ne b_y(i)$. A single member of the subfamily contains
all $(z,w)$ where $z,w$ are predecessors of $x,y$ respectively,
both still at or above $\beta$, and
$q(z)=q(x)$, $q(w)=q(y)$. Predecessors may be the nodes
themselves.

## Proof

Fix a countable basis for $Y$. For each ordered pair of basic
open sets $B,C$, consider the relation on $(s,t)$ saying that
one family member contains the whole product of their cones
restricted to colours in $B,C$, respectively. Reflect each
relation at coordinate $i$ and choose $\beta$ bounding all
the resulting levels. Below $\beta$ there are countably many
pairs of nodes. For every relevant pair and every applicable
$B,C$ choose one witnessing family member.

Around a given $(x,y)$ choose a basic open rectangle inside
the witnessing open set. On each side force its finitely
many bit tests by passing to a higher cone extending the
given node. Refine the two colour conditions to basic sets
$B,C$ containing the given colours. The two new roots belong
to the relation for $B,C$, and their letters at $i$ differ
since this coordinate is already below the two original heights.
Reflection gives a pair of predecessors below $\beta$, hence
predecessors also of $x,y$. Their chosen family member works
for every stated pair $(z,w)$. $\blacksquare$
