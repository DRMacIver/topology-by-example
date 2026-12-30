---
name: Local constancy at every point moved by a continuous map
kind: general
concerns: {properties: [countable-sets-closed, rigid]}
status: lean
lean: TopologyByExample.ProjectiveFree.constant_near_moved
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-colours-realization.md)
with second-countable colour space, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
If $S\subseteq X$ and $f:S\to X$ is continuous, then $f$ is
locally constant at each $x\in S$ with $f(x)\ne x$.

## Proof

The moved points form an open set $M$ of $S$, since $X$ is
Hausdorff. By the [image bound](souslin-marker-countable-moved-image.md),
$f[M]\setminus\{f(x)\}$ is countable and therefore closed in
$X$. Delete its preimage from $M$ to obtain an open neighbourhood
of $x$ on which $f$ is constant. $\blacksquare$
