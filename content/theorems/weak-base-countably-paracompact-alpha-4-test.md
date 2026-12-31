---
name: '$\alpha_1$ and first countability from weak bases, $\alpha_4$ and small countably compact sets'
kind: general
concerns:
  properties: [weakly-first-countable, countably-paracompact, alpha-4, countably-compact, countable, alpha-1, frechet-urysohn, first-countable]
status: lean
lean: TopologyByExample.Alpha.weak_cluster_test
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose every closed
[countably compact](../properties/countably-compact.md) set contains only
[countably many](../properties/countable.md) nonisolated points of $X$.
Then $X$ has [$\alpha_1$](../properties/alpha-1.md). If $X$ is also
[Fréchet–Urysohn](../properties/frechet-urysohn.md), it is
[first countable](../properties/first-countable.md).

## Proof

For each $x$, the points that cannot be separated from $x$ by disjoint
neighbourhoods form a
[closed countably compact set](countably-paracompact-neighbourhood-cluster-points.md).
Only countably many are nonisolated in $X$. Thus
[weak bases give the required countable families](weak-base-countable-cluster-points.md)
for the [$cs^*$-character argument](alpha-4-countable-cs-star-no-separation.md),
which yields both conclusions. $\blacksquare$
