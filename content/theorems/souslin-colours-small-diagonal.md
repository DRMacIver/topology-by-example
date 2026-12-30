---
name: A diagonal obstruction for spaces indexed by a Souslin tree
kind: general
concerns: {properties: [small-diagonal, second-countable, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectiveTree.Presentation.not_small_diagonal
---
## Statement

Assume the hypotheses of the [Souslin tree covering
theorem](souslin-colours-hereditarily-lindelof.md), and suppose
the indexing map $p:T\to X$ is also injective. Then $X$ has
no [small diagonal](../properties/small-diagonal.md).

## Proof

Let $U$ be an open neighbourhood of the diagonal in $X^2$.
Cover $X$ by open sets $V$ with $V\times V\subseteq U$. Above
the level supplied by the covering argument, two nodes of equal
colour in a common cone have their images in one such $V$.
Indeed, for the first node the witnessing minimal predecessor
lies below the root of the cone, and the witnessing colour
neighbourhood also contains the colour of the second node.

Fix a colour. For each $\xi<\omega_1$ take two comparable,
distinct nodes of this colour with heights at least $\xi$.
This is possible since the colour occurs above every node and
the tree is normal. Take the corresponding ordered pairs of
points of $X$. They are off the diagonal by injectivity and
form an uncountable set, since even their first coordinates
come from unbounded heights.

Every open neighbourhood of the diagonal contains all but
countably many pairs by the first paragraph. Thus no uncountable
subfamily has closure missing the diagonal. $\blacksquare$
