---
name: "Hyperconnected Baire spaces with $G_\\delta$ points have at most one point"
kind: implication
hypotheses: [baire, hyperconnected, gdelta-points]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_baire_of_preirreducible_of_gdeltaPoints
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) [Baire](../properties/baire.md) space with [$G_\delta$ points](../properties/gdelta-points.md) has [at most one point](../properties/subsingleton.md).

## Proof

If $x$ is a point of the space, write $\{x\}$ as a countable intersection of open neighbourhoods of $x$. Every one of these neighbourhoods is dense by hyperconnectedness, so their intersection is dense by the Baire property. But $\{x\}$ is also closed, since [$G_\delta$ points imply the T₁ axiom](gdelta-points-implies-t1.md). Thus the whole space equals $\{x\}$. $\blacksquare$
