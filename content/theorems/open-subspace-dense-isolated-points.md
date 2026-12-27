---
name: 'Open subspaces inherit dense isolated points'
kind: general
concerns:
  properties: [dense-isolated-points]
status: lean
lean: TopologyByExample.DenseIsolatedPoints.of_isOpenEmbedding
---
## Statement

If $X$ embeds as an open subspace of a space $Y$ with
[dense isolated points](../properties/dense-isolated-points.md),
then $X$ has dense isolated points.

## Proof

The image of a nonempty open subset of $X$ is open in $Y$, hence
contains an isolated point of $Y$. Its preimage is an isolated point
of $X$. $\blacksquare$
