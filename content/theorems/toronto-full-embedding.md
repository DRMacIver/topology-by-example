---
name: Embedding into a Toronto space of the same size
kind: general
concerns:
  properties: [toronto]
status: lean
lean: TopologyByExample.TorontoSpace.of_embedding_of_mk
---
## Statement

If $X$ embeds into a [Toronto space](../properties/toronto.md) $Y$
and $|Y|\le |X|$, then $X$ is Toronto.

## Proof

The image has cardinality $|X|$, which is at least $|Y|$ and at most
$|Y|$. Thus it is homeomorphic to $Y$. The embedding identifies $X$
with this image, and homeomorphisms preserve the Toronto property by
transporting subspaces of the same cardinality. $\blacksquare$
