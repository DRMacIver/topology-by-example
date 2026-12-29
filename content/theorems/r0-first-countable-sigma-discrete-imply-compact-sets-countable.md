---
name: Compact subsets of first countable σ-discrete R₀ spaces are countable
kind: implication
hypotheses: [r0, first-countable, sigma-discrete]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.compactSetsCountable
---
## Statement

In a [first countable](../properties/first-countable.md),
[σ-discrete](../properties/sigma-discrete.md)
[$R_0$ space](../properties/r0.md), [every compact subset is countable](../properties/compact-sets-countable.md).

## Proof

Let $K$ be compact. Take a [countable subset](compact-sets-in-first-countable-sigma-discrete-spaces.md)
$A$ of $K$ such that each $x\in K$ belongs to every open neighbourhood
of some $a\in A$. By $R_0$, $x$ and $a$ then have exactly the same
open neighbourhoods.

Fix a countable cover by discrete subspaces. Each member contains at
most one point indistinguishable from a given $a$, since its points
can be isolated from one another by open sets. Taking all members of
the cover and all $a\in A$ accounts for $K$ by countably many sets
of at most one point. $\blacksquare$
