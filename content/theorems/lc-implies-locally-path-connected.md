---
name: 'Every $LC$ space is locally path connected'
kind: implication
hypotheses: [lc]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.a5_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a5_2 _ _ h1)"
---
## Statement

Every $LC$ space is locally path connected.

## Proof

Let $U$ be open. For each $x\in U$ choose a neighbourhood $V\subseteq U$ of $x$ whose inclusion into
$U$ is homotopic to a constant. The tracks of the homotopy place $V$ inside the path component of
$x$ in $U$. Each path component of $U$ is therefore open and gives a path connected neighbourhood of
each of its points. $\blacksquare$
