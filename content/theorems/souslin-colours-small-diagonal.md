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
Cover $X$ by open sets $V$ with $V\times V\subseteq U$, and let
$\alpha$ be the countable ordinal that the proof of the [covering
theorem](souslin-colours-hereditarily-lindelof.md) supplies for this
family. If $s$ has height at least $\alpha$, any two nodes of equal
colour in the cone at $s$ have their images in one such $V$.
Indeed, the minimal node used there to cover the image of the first
node lies below $s$, and the corresponding basic set of colours also
contains the colour of the second node.

Fix a colour. For each $\xi<\omega_1$ take two comparable,
distinct nodes of this colour with heights at least $\xi$.
This is possible since the colour occurs above every node and
every node has nodes above it at all greater heights. Take the
corresponding ordered pairs of points of $X$, the lower node first. They are off the diagonal by injectivity and
form an uncountable set, since even their first coordinates
come from unbounded heights.

Every open neighbourhood of the diagonal contains all but
countably many pairs, by the first paragraph applied to the cone
at the lower node of each pair. Thus no uncountable
subfamily has closure missing the diagonal. $\blacksquare$
