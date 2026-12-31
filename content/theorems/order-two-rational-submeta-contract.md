---
name: Rationally acyclic, semilocally contractible submetacompact spaces of dimension at most one have trivial first homology
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, submetacompact, rationally-acyclic]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.LiftedGroups.trivialFirstHomology_of_rationallyAcyclic
lean_proof: "@TopologyByExample.LiftedGroups.trivialFirstHomology_of_rationallyAcyclic X t h4 (@TopologyByExample.LiftedGroups.of_submeta X t h1 h3 (@TopologyByExample.LiftedGroups.contract X t h2))"
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [rationally acyclic](../properties/rationally-acyclic.md),
then it has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Point closures are compact. Indeed, add $X\setminus\overline{\{x\}}$
to a cover of $\overline{\{x\}}$ by open sets of $X$. By submetacompactness
there is an open refinement with only finitely many members containing $x$.
These cover $\overline{\{x\}}$, since every open set meeting the closure
contains $x$.

Submetacompactness passes to closed subspaces, so each closed countably
compact subset is [compact](countably-compact-submetacompact-implies-compact.md).

Each point has an open neighbourhood whose inclusion into $X$ is
nullhomotopic. Thus any loop there contracts freely in $X$, so its
class is also trivial at its basepoint.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Rational acyclicity makes integral first homology a torsion group,
whereas the partial lifts make it torsion-free. Thus
[first homology vanishes](partial-lifts-rationally-acyclic-trivial-first-homology.md). $\blacksquare$
