---
value: false
status: lean
lean: TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup
---
The space $X$ is a subspace of [Baire space](../baire-space/index.md), so it is Hausdorff and [zero-dimensional](zero-dimensional.md), and it is closed under changing finitely many coordinates of a point. We check the hypothesis of the [orbit obstruction](../../theorems/orbit-obstruction-compact-open-homeo-group.md).

*Finite changes stay in an orbit.* Let $z, z' \in X$ differ only in coordinates below $n$, with initial segments $s \ne s'$ of length $n$. The map that replaces the initial segment $s$ by $s'$ and $s'$ by $s$, and fixes every point beginning with neither, is a homeomorphism of Baire space onto itself. It changes only finitely many coordinates of each point, so it maps $X$ onto itself, and it carries $z$ to $z'$.

*Orbits escape compact sets.* Let $O$ be an orbit, $V$ an open set containing a point $z \in O$ and $K$ a compact set. Some $n$ has the property that $V$ contains every point of $X$ agreeing with $z$ in the coordinates below $n$. The image of $K$ under the $n$-th coordinate is a compact subset of the discrete space $\mathbb{N}$, so it is bounded by some $m$. Changing the $n$-th coordinate of $z$ to $m + 1$ gives a point of $X$ that lies in $V$, lies outside $K$ and, by the first part, lies in $O$.

So the orbit obstruction applies, and $X$ has no compact-open topological homeomorphism group. $\blacksquare$
