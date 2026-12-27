---
name: Adjoining a closed point preserves complete Baireness
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.iff_one_point
---
## Statement

Let $X$ be an open subspace of $Y$ with at most one point outside $X$.
Then $Y$ is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

Complete Baireness [passes to open subspaces](completely-baire-gdelta.md).
For the converse, $Y\setminus X$ is completely Baire because it has
at most one point. If $X$ is completely Baire it supplies an open
neighbourhood of each remaining point of $Y$, so the
[open neighbourhood criterion](completely-baire-open-outside.md) applies.
$\blacksquare$
