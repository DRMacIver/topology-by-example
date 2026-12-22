---
name: σ-compact R₁ Baire spaces with open orbits are locally relatively compact
kind: implication
hypotheses: [open-orbits, baire, sigma-compact, r1]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.OrbitInteriors.locallyRelativelyCompact_of_r1
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [R₁](../properties/r1.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

In an R₁ space each point $y$ of the closure of a compact set $K$ is
indistinguishable from some point of $K$. Otherwise each point of $K$ has
an open neighbourhood disjoint from an open neighbourhood of $y$. Taking a
finite subcover of $K$ and intersecting the corresponding neighbourhoods of
$y$ contradicts $y\in\overline K$. Hence any family of open sets covering $K$
also covers $\overline K$, so $\overline K$ is compact.

Take the closures of the members of a countable compact cover. This gives a
countable closed compact cover. For each $x$, a
[homeomorphism](open-orbits-baire-closed-cover.md) carries $x$ into the
interior of some member. Its inverse image is a closed compact neighbourhood
of $x$. $\blacksquare$
