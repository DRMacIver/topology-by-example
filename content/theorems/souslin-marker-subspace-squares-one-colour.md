---
name: Every subspace of a one-coloured tree reflecting pairs has a Lindelöf square
kind: general
concerns: {properties: [lindelof-square, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectiveFree.subspace_square
---
## Statement

Let $X$ satisfy the hypotheses of the
[selection theorem](souslin-marker-control-of-pairs.md)
with a single colour. For every $S\subseteq X$, the
square $S^2$ is [Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover of $S^2$, for each $x\in S$ choose
a basic neighbourhood $C_x$ whose square is covered by
one member. Since there is just one colour, finitely many
bits suffice to define $C_x$. Choose countably many $C_x$
covering $S$ by [hereditary Lindelöfness](souslin-colours-hereditarily-lindelof.md).

All pairs in $S^2$ agreeing on the countably many bits used
in this selection are covered by the corresponding squares.
The rest of $S^2$ is Lindelöf by the
[off-diagonal criterion](souslin-marker-lindelof-off-diagonal.md).
Complete the chosen family by a countable subcover of that
remainder. $\blacksquare$
