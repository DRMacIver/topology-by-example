---
name: $G_\delta$ subspaces of completely Baire spaces
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.of_gdelta
---
## Statement

Every $G_\delta$ subspace of a [completely Baire](../properties/completely-baire.md) space is completely Baire.

## Proof

Suppose $F$ is relatively closed in a $G_\delta$ subset $G$
of the space. Its closure $K$ in the whole space is Baire.
Then $F=G\cap K$ is a [dense $G_\delta$ in $K$](dense-gdelta-baire-subspace.md),
hence Baire. $\blacksquare$
