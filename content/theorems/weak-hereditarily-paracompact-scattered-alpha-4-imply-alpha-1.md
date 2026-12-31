---
name: 'From $\alpha_4$ to $\alpha_1$ on weakly first countable scattered hereditarily paracompact spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, scattered, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.of_paracompact_scattered
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_paracompact_scattered X t h1 h2 h3).2 h4
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [scattered](../properties/scattered.md). If
$X$ is [$\alpha_4$](../properties/alpha-4.md), it is
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Each closed separable subspace $C$ is hereditarily paracompact,
so it is [hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
As scatteredness passes to subspaces, $C$ is
[countable](hereditarily-lindelof-scattered-implies-countable.md).
Use the [closed separable test for weak bases](weak-base-closed-separable-selection.md)
to obtain $\alpha_1$. $\blacksquare$
