---
value: false
status: lean
lean: TopologyByExample.SharpGraphs.ReflectedGraphSum.not_cdh
lean_proof: 'TopologyByExample.SharpGraphs.ReflectedGraphSum.not_cdh ℕ'
---
The space $R_0$ is [separable](../../families/quadratic-transversal-graphs/values/separable.md) and [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md). It is [connected](../../theorems/transversal-graph-no-cut-points.md) and has
[more than one point](../../families/quadratic-transversal-graphs/values/not-countable-homeomorphism-group.md), so it is not discrete. By the theorem on
[separable uniquely homogeneous spaces](../../theorems/separable-cdh-uniquely-homogeneous-implies-discrete.md) there are countable dense sets $D,D'\subseteq R_0$ such that no homeomorphism of $R_0$ maps $D$ onto $D'$.

Let $E$ be the union of countable dense subsets of the spaces $R_n$ for $n\ge1$. Then $D\cup E$ and $D'\cup E$ are countable dense subsets of $X$. A homeomorphism of $X$ that maps the first onto the second
[restricts to a homeomorphism of $R_0$](results/homeomorphisms.md) that maps $D$ onto $D'$. So there is none. $\blacksquare$
