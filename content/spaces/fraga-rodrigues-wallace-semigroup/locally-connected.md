---
value: true
status: lean
lean: TopologyByExample.Spaces.FragaRodriguesWallace.wallace_locallyConnectedSpace
---
Let $i:S\to\mathbb T^{\mathcal H}$ be the evaluation map, which induces the topology of $S$. A
neighbourhood of a point $y$ contains the set of all $x$ with $i(x)_\chi\in u_\chi$ for $\chi\in F$,
where $F\subseteq\mathcal H$ is finite and $u_\chi$ is an open set containing $i(y)_\chi$. For $\chi\in F$ choose
an open arc $O_\chi\ni i(y)_\chi$ whose closure is contained in $u_\chi$. Then
$$P=\{x\in S:i(x)_\chi\in\overline{O_\chi}\text{ for all }\chi\in F\}$$
is a neighbourhood of $y$ inside the given one.

As in the proof that [$S$ is connected](connected.md), the hypotheses of the theorem on [boxes in countably compact subspaces of powers](../../theorems/countably-compact-boxes-connected.md)
are satisfied. So $P$ is connected. Thus every point has a neighbourhood base of
connected sets, and $S$ is locally connected. $\blacksquare$
