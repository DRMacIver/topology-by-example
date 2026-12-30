---
name: Vanishing Euler characteristic for H-space structures on van Douwen D-spaces of dimension at most one
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, dim-at-most-one, van-douwen-d-space]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.kernel
lean_proof: "TopologyByExample.HSpaceEuler.kernel h1 h4 h6"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

Point closures are [compact](finite-dimensional-compact-point-closures.md).
Every closed countably compact subset inherits the D-space property.
Given an open cover of that subset, assign a covering neighbourhood
to each point. The closed discrete kernel is finite by countable
compactness, giving a finite subcover.

These conditions give the [bound on adherence](dimension-one-bounded-core.md)
needed for the [two shrinkings lemma](dimension-one-two-shrinkings.md).
Thus any open neighbourhood assignment admits a finite open refinement
over each compact set with multiplicity at most two.

The union of the images of finitely many singular simplices is compact.
Apply the [criterion for H-spaces](h-space-euler-bounded-refinements.md)
with multiplicity bound two. $\blacksquare$
