---
property: countable-dense-homogeneous
value: false
status: lean
lean: TopologyByExample.SharpGraphs.PrimeGraphSum.not_cdh
lean_proof: 'TopologyByExample.SharpGraphs.PrimeGraphSum.not_cdh L'
---
The space $A_2$ is [separable](../../quadratic-transversal-graphs/values/separable.md) and [uniquely
homogeneous](../../quadratic-transversal-graphs/values/uniquely-homogeneous.md). It is [connected](../results/homeomorphisms.md) with more than one point, so it is not discrete. By the theorem on
[separable uniquely homogeneous spaces](../../../theorems/separable-cdh-uniquely-homogeneous-implies-discrete.md) there are countable dense sets $D,D'\subseteq A_2$ such that no homeomorphism of $A_2$ maps
$D$ onto $D'$.

For every odd prime $p$ choose a countable dense set $E_p\subseteq A_p$, and let $E$ be their union. Then $D\cup E$ and $D'\cup E$ are countable dense subsets of $X$. A homeomorphism of $X$ that maps the first onto the second
[restricts to a homeomorphism of $A_2$](../results/homeomorphisms.md) that maps $D$ onto $D'$. So there is none. $\blacksquare$
