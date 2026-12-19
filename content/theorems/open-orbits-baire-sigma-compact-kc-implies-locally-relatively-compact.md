---
name: σ-compact KC Baire spaces with open orbits are locally relatively compact
kind: implication
hypotheses: [open-orbits, baire, sigma-compact, kc-space]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.OrbitInteriors.locallyRelativelyCompact_of_kc
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [KC](../properties/kc-space.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Choose a countable compact cover. Its members are closed by the KC condition.
For each $x$, a [homeomorphism](open-orbits-baire-closed-cover.md) carries $x$
into the interior of some member $K$ of the cover. The inverse image of $K$
is a closed compact neighbourhood of $x$. $\blacksquare$
