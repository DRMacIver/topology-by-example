---
name: 'From $\alpha_4$ to $\alpha_1$ on hereditarily paracompact weakly first countable spaces with $G_\delta$ points'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, gdelta-points, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.of_paracompact_gdelta
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_paracompact_gdelta X t h1 h2 h3).2 h4
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [hereditarily paracompact](../properties/hereditarily-paracompact.md)
and has [$G_\delta$ points](../properties/gdelta-points.md). If $X$
is [$\alpha_4$](../properties/alpha-4.md), then $X$ is
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix $x\in X$. Take [closed neighbourhoods with countable intersection](hereditarily-paracompact-gdelta-closed-intersection.md)
$V_n$ at $x$. Every point that cannot be separated from $x$ by
disjoint neighbourhoods belongs to every $V_n$. Thus the
[weak base criterion](weak-base-countable-cluster-points.md)
gives each point a countable family of sets witnessing convergence to
it. This
[upgrades $\alpha_4$ to $\alpha_1$](alpha-4-countable-cs-star-no-separation.md). $\blacksquare$
