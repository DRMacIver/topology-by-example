---
name: Rationally acyclic, locally path connected, semilocally simply connected countably metacompact meta-Lindelöf spaces of dimension at most one have trivial first homology
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, countably-metacompact, meta-lindelof, rationally-acyclic]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.LiftedGroups.trivialFirstHomology_of_rationallyAcyclic
lean_proof: "@TopologyByExample.LiftedGroups.trivialFirstHomology_of_rationallyAcyclic X t h6 (@TopologyByExample.LiftedGroups.of_meta X t h1 h4 h5 (@TopologyByExample.LiftedGroups.path X t h2 h3))"
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [rationally acyclic](../properties/rationally-acyclic.md),
then it has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Point closures are countably compact. Indeed, add $X\setminus\overline{\{x\}}$
to a countable cover of $\overline{\{x\}}$ by open sets of $X$ and take a
point-finite open refinement. The members meeting the closure all contain
$x$, so there are finitely many of them.
Every closed countably compact subset inherits meta-Lindelöfness
and is [compact](countably-compact-meta-lindelof-implies-compact.md).
In particular the point closures are compact.

Take a path connected open neighbourhood in which all loops based
at the centre contract in $X$. Conjugating by paths to the centre
gives the same conclusion for loops based anywhere in the neighbourhood.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Rational acyclicity makes integral first homology a torsion group,
whereas the partial lifts make it torsion-free. Thus
[first homology vanishes](partial-lifts-rationally-acyclic-trivial-first-homology.md). $\blacksquare$
