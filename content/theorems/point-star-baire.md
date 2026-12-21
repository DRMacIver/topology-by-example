---
name: The Baire property of a star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.baire, result.baire]
status: lean
lean: TopologyByExample.PointStar.baire
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.baire"
---
## Statement

If $X$ is [Baire](../properties/baire.md), so is its
[star of pointed copies](../operators/point-star.md).

## Proof

Let $V$ be a nonempty open set and let $G_n$ be dense open sets in
the star. Each $G_n$ contains the isolated hub, so if $V$ contains
the hub the intersection meets $V$ there.

Otherwise choose a branch meeting $V$. Its trace $A$ of $V$ is open
in the branch and misses the mark. Every open subset of $A$ is open
in the star, since it too misses the mark. Thus the sets $G_n\cap A$
are dense open in $A$. As a nonempty open subspace of a Baire space,
$A$ is Baire, so their intersection meets $V$. $\blacksquare$
