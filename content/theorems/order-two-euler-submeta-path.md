---
name: Abelian fundamental groups at Euler characteristic zero in submetacompact spaces of dimension at most one under local path connectedness
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, submetacompact, path-connected, aspherical, euler-characteristic-zero, finitely-generated-fundamental-group]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.abelian_of_aspherical_euler
lean_proof: "@TopologyByExample.LiftedGroups.abelian_of_aspherical_euler X t h5 h6 h7 h8 (@TopologyByExample.LiftedGroups.of_submeta X t h1 h4 (@TopologyByExample.LiftedGroups.path X t h2 h3))"
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
and [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Every point $x$ has compact closure. Indeed, given a cover of
$\overline{\{x\}}$ by open sets of $X$, adjoin the complement of the
closure. By submetacompactness the resulting cover of $X$ has an open
refinement with only finitely many members containing $x$. Every member
meeting $\overline{\{x\}}$ contains $x$, so these finitely many cover it.
Submetacompactness passes to closed subspaces, so each closed countably compact
subset is [compact](countably-compact-submetacompact-implies-compact.md).

Take a path connected open neighbourhood in which all loops based
at the centre contract in $X$. Conjugating by paths to the centre
gives the same conclusion for loops based anywhere in the neighbourhood.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Fix $x\in X$. Finite generation now gives
[freeness of the fundamental group](partial-lifts-free-fundamental-groups.md)
at $x$. Asphericity and vanishing Euler characteristic give
[first Betti number one](partial-lifts-aspherical-euler-zero-betti-one.md),
so the group is [cyclic](free-fundamental-group-betti-one-cyclic.md)
and therefore abelian. $\blacksquare$
