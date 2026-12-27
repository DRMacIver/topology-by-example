---
name: Functionally countable products with a dense union of compact sets
kind: general
concerns: {properties: [functionally-countable, sigma-compact, separable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.prod_dense_compacts
---
## Statement

Let $X$ and $Y$ be [functionally countable](../properties/functionally-countable.md). Suppose that countably many compact
subsets $K_i$ of $Y$ have dense union. Then $X\times Y$ is functionally
countable.

## Proof

Let $f\colon X\times Y\to\mathbb R$ be continuous. For each $i$ the map
$$
x\longmapsto f(x,\cdot)|_{K_i}
$$
is continuous into the metrizable space of continuous real functions on
$K_i$ with the topology of uniform convergence. Indeed, for fixed $x$
and $\varepsilon>0$, the open set of pairs $(x',y)$ where
$|f(x',y)-f(x,y)|<\varepsilon$ contains $\{x\}\times K_i$.
The tube lemma gives a neighbourhood of $x$ on which the inequality
holds throughout $K_i$.

The joint map is continuous into a countable product of metrizable
spaces and therefore has [countable range](functionally-countable-metrizable-images.md).
As the restrictions to the $K_i$ determine a continuous function on
$Y$ by density, only countably many sections $f(x,\cdot)$ occur.
Each has countable range and their ranges together cover the range of $f$. $\blacksquare$
