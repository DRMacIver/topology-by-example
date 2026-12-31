---
name: 'Unique homogeneity makes a pseudocompact Hausdorff topological group discrete'
kind: implication
hypotheses: [pseudocompact, t2, uniquely-homogeneous, admits-topological-group-structure]
conclusion: discrete
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.discrete_unique
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.discrete_unique X t h1 h2 h3 h4"
---
## Statement

A [pseudocompact](../properties/pseudocompact.md)
[Hausdorff](../properties/t2.md)
[uniquely homogeneous](../properties/uniquely-homogeneous.md) space
that [admits a topological group structure](../properties/admits-topological-group-structure.md)
is [discrete](../properties/discrete.md).

## Proof

Inversion is a homeomorphism fixing the identity. Unique homogeneity
forces $x^{-1}=x$ for every $x$, so $x^2=1$ and
$xy=(xy)^{-1}=y^{-1}x^{-1}=yx$.
A one-point group is discrete. Otherwise the
[Boolean group argument](pseudocompact-boolean-group-disconnected.md)
gives disconnectedness, and
[disconnected uniquely homogeneous spaces are discrete](uniquely-homogeneous-not-connected-implies-discrete.md).
$\blacksquare$
