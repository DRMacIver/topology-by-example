---
name: Vanishing Euler characteristic for H-space structures on submetacompact spaces of dimension at most one
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, dim-at-most-one, submetacompact]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.submeta
lean_proof: "TopologyByExample.HSpaceEuler.submeta h1 h4"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [submetacompact](../properties/submetacompact.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

Every point $x$ has compact closure. Indeed, given a cover of
$\overline{\{x\}}$ by open sets of $X$, adjoin the complement of the
closure. By submetacompactness the resulting cover of $X$ has an open
refinement with only finitely many members containing $x$. Every member
meeting $\overline{\{x\}}$ contains $x$, so these finitely many cover it.
Submetacompactness passes to closed subspaces, so each closed countably compact
subset is [compact](countably-compact-submetacompact-implies-compact.md).

These conditions give the [bound on adherence](dimension-one-bounded-core.md)
needed for the [two shrinkings lemma](dimension-one-two-shrinkings.md).
Thus any open neighbourhood assignment admits a finite open refinement
over each compact set with multiplicity at most two.

The union of the images of finitely many singular simplices is compact.
Apply the [criterion for H-spaces](h-space-euler-bounded-refinements.md)
with multiplicity bound two. $\blacksquare$
