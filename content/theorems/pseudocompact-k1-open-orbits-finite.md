---
name: 'Finiteness from pseudocompactness and compact coherence on open orbits'
kind: implication
hypotheses: [pseudocompact, abelian-homeomorphism-group, open-orbits, completely-regular, k1-space]
conclusion: finite
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.finite_of_pseudocompact
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.finite_of_pseudocompact X t h1 h2 h3 h4 (.inr (.inr (.inr (.inl h5))))"
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [pseudocompact](../properties/pseudocompact.md), with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is a [$k_1$-space](../properties/k1-space.md),
then $X$ is [finite](../properties/finite.md).

## Proof

Each orbit $O$ is clopen, hence a retract and therefore pseudocompact.
It inherits complete regularity and the $k_1$ property. Indeed, for
compact $K\subseteq X$ the set $K\cap O$ is compact and closed in
$K$, so a subset of $O$ with closed traces on compact subspaces of
$O$ also has closed traces on compact subspaces of $X$.

The orbit is homogeneous with commuting homeomorphisms, since its
homeomorphisms extend by the identity. Use
[evaluation at one point](abelian-homeomorphisms-separate-multiplication.md)
and the [compact coherence case](pseudocompact-semitopological-continuity.md)
to give it a topological group structure. Apply
[finiteness from the orbit groups](pseudocompact-open-orbit-groups-finite.md).
$\blacksquare$
