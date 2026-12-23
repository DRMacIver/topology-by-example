---
property: path-connected
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.pathConnectedSpace
lean_proof: "letI := TopologyByExample.BranchingSequences.GluedTree.pathConnectedSpace B; inferInstance"
---
Let $N$ be a basic neighbourhood in $T$ and $W=N\cap L$, and let $c$ be the point of $N$ to which the paths in the [description of the family](../index.md) lead. Let $a\in W$ be a representative of a point $p$ of the space. The path from $a$ to $c$ runs in $W$, and its points after the starting point belong to no pair. We regard them as points of the space, and replace the starting point $a$ by $p$. The result is a path from $p$ to $c$. It is continuous at the time $0$, because every neighbourhood of $p$ contains $V^\circ$ for some open set $V\subseteq L$ with $a\in V$.

This holds in particular for $N=T$. So all points of the space are joined by paths to the same point $c$. $\blacksquare$
