---
name: 'CW-complexes are countable-dimensional'
kind: implication
hypotheses: [cw-complex]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.CWComplexes.countableDimensional
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is
[countable-dimensional](../properties/countable-dimensional.md).

## Proof

Let $I_n$ be the discrete set indexing the $n$-cells, and
$\varphi_i$ their characteristic maps. For a compact set $K$ inside the
open unit $n$-ball, consider
$$
I_n\times K\longrightarrow X,\qquad (i,x)\longmapsto \varphi_i(x).
$$
It is continuous and injective. For a closed subset of the product,
its image meets each open cell in a compact set, since the slice in
each copy of $K$ is closed. Every closed cell meets only finitely many
open cells by closure finiteness. Thus the image meets each closed cell
in a closed set by Hausdorffness. The weak topology makes the image
closed in $X$, so the displayed map is an embedding.

The [product](product-countable-dimensional-preserves.md) is
countable-dimensional because $I_n$ is discrete and
[$K$ embeds into Euclidean space](embeddable-in-euclidean-space-implies-countable-dimensional.md).
Take a countable compact exhaustion of the open unit ball in each
dimension. The resulting images give a
[countable cover by countable-dimensional subspaces](countable-dimensional-from-countable-cover.md). $\blacksquare$
