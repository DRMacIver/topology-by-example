---
property: locally-path-connected
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.locallyPathConnectedSpace
lean_proof: "TopologyByExample.BranchingSequences.GluedTree.locallyPathConnectedSpace B"
---
Let $N$ be a basic neighbourhood in $T$ and $W=N\cap L$, and let $c$ be the point of $N$ to which the paths in the [description of the family](../index.md) lead. Let $a\in W$ be a representative of a point $p$ of the space. The path from $a$ to $c$ runs in $W$, and its points after the starting point belong to no pair. We regard them as points of the space, and replace the starting point $a$ by $p$. The result is a path from $p$ to $c$. It is continuous at the time $0$, because every neighbourhood of $p$ contains $V^\circ$ for some open set $V\subseteq L$ with $a\in V$.

If $p\in V^\circ$ for some $V\supseteq W$, then this path runs in $V^\circ$. Now let $p$ be a point of the space, and let $U\subseteq L$ be an open set with $p\in U^\circ$. Every representative $a$ of $p$ has a basic neighbourhood $N_a$ in $T$ with $N_a\cap L\subseteq U$. Let $V$ be the union of the sets $N_a\cap L$. It is the union of one or two sets, and $p\in V^\circ\subseteq U^\circ$. Let $c_a$ be the point of $N_a$ to which the paths lead. Every point of $V^\circ$ has a representative in some set $N_a\cap L$. So it is joined to $c_a$ by a path in $V^\circ$. The point $p$ is joined to every $c_a$ by a path in $V^\circ$. So $V^\circ$ is path connected. $\blacksquare$
