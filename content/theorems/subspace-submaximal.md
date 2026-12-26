---
name: Subspaces of submaximal spaces are submaximal
kind: general
concerns:
  properties: [submaximal]
status: lean
lean: TopologyByExample.SubmaximalSpace.of_isEmbedding
---
## Statement

If $X$ embeds in a [submaximal](../properties/submaximal.md) space $Y$,
then $X$ is submaximal.

## Proof

Identify $X$ with its image. Each subset of $X$ is
[locally closed in $Y$](submaximal-iff-locally-closed.md).
Intersecting the open and closed sets in such a representation with $X$ gives
a locally closed representation in $X$. By the same characterisation,
$X$ is submaximal. $\blacksquare$
