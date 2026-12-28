---
name: Adjoining isolated points preserves complete Baireness
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.iff_isolated_complement
---
## Statement

If $X$ is a closed subspace of $Y$ and every point outside $X$ is
isolated, then $Y$ is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

Complete Baireness [passes to closed subspaces](completely-baire-closed-embeddings.md).
Conversely, if $X$ is completely Baire then each remaining point
has its singleton as a completely Baire open neighbourhood.
Apply the [open neighbourhood criterion](completely-baire-open-outside.md).
$\blacksquare$
