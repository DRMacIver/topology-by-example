---
name: Mutual embeddings without a homeomorphism
status: lean
lean: TopologyByExample.BookIllustrations.mutual_interval_embeddings
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 7, p. 61'}
---
## Statement

The inclusion $(0,1)\hookrightarrow[0,1]$ and the affine map
$$[0,1]\longrightarrow(0,1),\qquad x\longmapsto x/2+1/4$$
are topological embeddings. The latter has image $[1/4,3/4]$.
Nevertheless, $(0,1)$ and $[0,1]$ are not homeomorphic.

## Proof

The first map is a subspace inclusion. The second is continuous and
injective, with continuous inverse $y\mapsto2y-1/2$ on its image.
The closed interval is compact, while the open interval is homeomorphic
to the noncompact real line. Compactness excludes a homeomorphism between
them. $\blacksquare$
