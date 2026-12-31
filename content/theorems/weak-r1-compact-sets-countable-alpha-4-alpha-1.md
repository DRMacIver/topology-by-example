---
name: 'From $\alpha_4$ to $\alpha_1$ with weak first countability for $R_1$ spaces with only countable compact subsets'
kind: implication
hypotheses: [weakly-first-countable, r1, alpha-4, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.selection_of_r1_compact
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.selection_of_r1_compact X t h1 h2 h3 h4).1
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
is [$R_1$](../properties/r1.md) and has [$\alpha_4$](../properties/alpha-4.md).
Suppose also that $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

In an $R_1$ space the points that cannot be separated from $x$
by disjoint neighbourhoods are exactly the points indistinguishable from $x$. They
form a compact set since any open set containing $x$ contains them all.
Hence this set is countable.
The [weak base criterion](weak-base-countable-cluster-points.md)
now gives each point a countable family of sets witnessing convergence
to it. Apply the
[selection theorem for $\alpha_4$ and such families](alpha-4-countable-cs-star-no-separation.md). $\blacksquare$
