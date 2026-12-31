---
name: Vanishing Euler characteristic for H-space structures on R₀ spaces of dimension at most one
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, dim-at-most-one, r0]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.symmetric
lean_proof: "TopologyByExample.HSpaceEuler.symmetric h1 h4"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ satisfies the [$R_0$ axiom](../properties/r0.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

In an $R_0$ space of dimension at most one, every open neighbourhood
assignment has a finite open refinement over each compact set with
multiplicity at most two. This is the first part of the proof of the
[theorem on partial lifts](order-two-partial-lifts-r0.md), which does
not use the hypothesis on paths.

The union of the images of finitely many singular simplices is compact.
Apply the [criterion for H-spaces](h-space-euler-bounded-refinements.md)
with multiplicity bound two. $\blacksquare$
