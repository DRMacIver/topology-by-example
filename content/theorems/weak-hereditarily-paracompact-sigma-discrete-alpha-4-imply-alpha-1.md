---
name: 'From $\alpha_4$ to $\alpha_1$ on weakly first countable $\sigma$-discrete hereditarily paracompact spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, sigma-discrete, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.of_paracompact_layers
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_paracompact_layers X t h1 h2 h3).2 h4
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [σ-discrete](../properties/sigma-discrete.md). If
$X$ is [$\alpha_4$](../properties/alpha-4.md), it is
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Each closed separable subspace $C$ is hereditarily paracompact,
so it is [hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
In particular each discrete subspace of $C$ is Lindelöf and hence countable.
Intersect the countably many discrete layers of $X$ with $C$.
Each intersection is countable, so $C$ is countable.
Use the [closed separable test for weak bases](weak-base-closed-separable-selection.md)
to obtain $\alpha_1$. $\blacksquare$
