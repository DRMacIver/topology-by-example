---
value: true
status: lean
lean: TopologyByExample.StrataProducts.smallCrownCantor_pseudocompactSpace
---
The first factor is the refinement of the product $X$ of $\{0,1\}^{\mathbb N}$ and an indiscrete space with two points by a dense stratification over the [crown $P$ with eight elements](../cantor-set-crown-eight/index.md). The second factor is the refinement of $Y=\{0,1\}^{\mathbb N}$ by a dense stratification over
$\{0,1\}$. By the theorem on
[products of refinements by dense stratifications](../../theorems/dense-stratification-product.md) the product is the refinement of $X\times Y$ by a dense stratification over
$P\times\{0,1\}$.

Any two elements of $P$ are joined by a finite sequence in which consecutive elements are comparable. By changing one coordinate at a time we see that $P\times\{0,1\}$ has the same property. So every continuous real function on the product is continuous on $X\times Y$, because
[refining by a dense stratification over a connected order preserves maps to regular spaces](../../theorems/dense-stratification-connected-order.md). Since $X\times Y$ is compact, the function is bounded. $\blacksquare$
