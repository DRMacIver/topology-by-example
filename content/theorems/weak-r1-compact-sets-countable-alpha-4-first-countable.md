---
name: 'First countability from weak first countability, the Fréchet–Urysohn property and $\alpha_4$ for $R_1$ spaces with only countable compact subsets'
kind: implication
hypotheses: [weakly-first-countable, r1, alpha-4, compact-sets-countable, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.selection_of_r1_compact
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.selection_of_r1_compact X t h1 h2 h3 h4).2 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
is [$R_1$](../properties/r1.md) and has [$\alpha_4$](../properties/alpha-4.md).
Suppose also that $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).
If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), it is
[first countable](../properties/first-countable.md).

## Proof

In an $R_1$ space the points that cannot be separated from $x$
by disjoint neighbourhoods are exactly the points indistinguishable from $x$. They
form a compact set since any open set containing $x$ contains them all.
Hence this set is countable.
The [weak base criterion](weak-base-countable-cluster-points.md)
now gives each point a countable family of sets witnessing convergence
to it. Apply the
[selection theorem for $\alpha_4$ and such families](alpha-4-countable-cs-star-no-separation.md). $\blacksquare$
