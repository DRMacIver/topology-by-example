---
name: 'First countability from weak first countability and countable fan tightness in hereditarily paracompact $\sigma$-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, sigma-discrete, t-half, countable-fan-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.first_of_para_layers
lean_proof: >-
  @TopologyByExample.RadialMore.Weak.first_of_para_layers X t h1 h2 h3 h4 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md),
[$\sigma$-discrete](../properties/sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ has
[countable fan tightness](../properties/countable-fan-tightness.md),
then it is [first countable](../properties/first-countable.md).

## Proof

The hypotheses give
[strict Fréchet–Urysohn selection](weak-hereditarily-paracompact-sigma-discrete-fan-imply-strict-frechet.md),
hence [strong Fréchet–Urysohn selection](strictly-frechet-urysohn-implies-strongly-frechet-urysohn.md)
and [$\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).

Let $K$ be closed and countably compact in $X$. By paracompactness of
$K$ it is [compact](paracompact-countably-compact-implies-compact.md).
The nonisolated points of $X$ in $K$ form a closed subspace $S$ of $X$.
By $T_{1/2}$ every singleton in $S$ is closed in $X$. Also $S$ is
hereditarily paracompact and $\sigma$-discrete. It inherits weak bases
by restriction since it is closed. Thus $S$ is a compact $T_1$ space
to which the [countability theorem](weak-hereditarily-paracompact-r0-sigma-discrete-compact-sets-countable.md)
applies. As $X$ is countably paracompact, the
[countable compactness test](weak-base-countably-paracompact-alpha-4-test.md)
proves first countability. $\blacksquare$
