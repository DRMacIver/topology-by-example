---
name: Distinguishing sections on a dense union of compact sets
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-rothberger, projectively-hurewicz, projectively-gamma, functionally-countable]}
status: lean
lean: TopologyByExample.Projectively.Stable.prod_dense_compacts
---
## Statement

Suppose $X$ is [functionally countable](../properties/functionally-countable.md) and $Y$ has a dense
union of countably many compact subspaces. Then each of the
[five projective covering properties](projective-selection-continuous-images.md)
passes from $Y$ to $X\times Y$.

## Proof

Write $(K_i)$ for the compact subspaces. Given a continuous map
$f:X\times Y\to Z$ onto a separable metrizable space, take the map
$$
   X\longrightarrow \prod_i C(K_i,Z),\qquad
   x\longmapsto (y\mapsto f(x,y))_i.
$$
Each function space has the topology of uniform convergence for a
compatible metric on $Z$. This is metrizable since each $K_i$ is
compact. Joint continuity of $f$ and compactness of $K_i$ give
continuity into each factor. Indeed at a fixed $x_0$ the continuous
function $(x,y)\mapsto d(f(x,y),f(x_0,y))$ vanishes on
$\{x_0\}\times K_i$, so the tube lemma gives any prescribed bound
on a strip around that set.

The countable product is metrizable and therefore this map has
[countable image](functionally-countable-metrizable-images.md).
Agreement on the dense union of the $K_i$ implies agreement on $Y$.
Thus only countably many maps $y\mapsto f(x,y)$ occur. Their ranges
cover $Z$, so apply the [countable image argument](projective-selection-countable-images.md)
and test $Z$ by its identity map. If $X$ is empty, the image is empty. $\blacksquare$
