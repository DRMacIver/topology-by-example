---
value: true
status: lean
lean: TopologyByExample.Spaces.CompactBooleanHomeoSpace.hasCountableDispersionSet
---
The trees $R_n$ are subtrees of the [rigid compact dendrite](../rigid-dendrite/index.md) $R$: each admits a continuous injection $f_n\colon R_n\to R$. There is a countable set $D\subseteq R$ [with totally disconnected complement](../rigid-dendrite/has-countable-dispersion-set.md). The set $D_n=f_n^{-1}(D)$ is countable. If $C\subseteq R_n\setminus D_n$ is connected, then $f_n(C)$ is a connected subset of $R\setminus D$, so $f_n(C)$, and hence $C$, has at most one point.

Let $E$ consist of the point at infinity and of the points of both copies of $D_n$ for every $n$. This is a countable set. Let $C$ be a nonempty connected set disjoint from $E$. Each copy of each $R_n$ is open, and it is closed because it is compact and the space is [Hausdorff](t2.md). So $C$ lies in a single copy of some $R_n$ and misses the copy of $D_n$ in it. Hence $C$ has at most one point. $\blacksquare$
