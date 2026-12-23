---
value: false
status: lean
lean: TopologyByExample.Spaces.FragaRodriguesWallace.group_not_extremallyDisconnected
---
The group $G$ is a [Hausdorff](t2.md) topological group, and its underlying group is free abelian, so $-x=x$ only for $x=0$. It is not discrete. Indeed, let $x$ be a nonzero element. By [countable compactness](countably-compact.md) the sequence $(nx)_{n\in\mathbb N}$ has a cluster point $a$. For every neighbourhood $N$ of $0$ there is a neighbourhood $V$ of $a$ with $V-V\subseteq N$, and $V$ contains $nx$ and $kx$ for some $n<k$. So $N$ contains the nonzero element $(k-n)x$. Hence $G$ is not extremally disconnected, by the [theorem on involutions](../../theorems/extremally-disconnected-involution.md) applied to $x\mapsto-x$. $\blacksquare$
