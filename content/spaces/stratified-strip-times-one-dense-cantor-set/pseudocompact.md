---
value: true
status: lean
lean: TopologyByExample.StrataProducts.strip_pseudocompactSpace
---
The first factor is the refinement of $X=\{0,1\}^{\mathbb N}\times[0,1]$ by a dense stratification over a finite partially ordered set $P$ with a least element. The second factor is the refinement of $Y=\{0,1\}^{\mathbb N}$ by a dense stratification over
$\{0,1\}$. By the theorem on
[products of refinements by dense stratifications](../../theorems/dense-stratification-product.md) the product is the refinement of $X\times Y$ by a dense stratification over
$P\times\{0,1\}$.

The partially ordered set $P\times\{0,1\}$ has a least element, so
[refining by a dense stratification over it preserves maps to regular spaces](../../theorems/dense-stratification-continuous-maps.md). Hence every continuous real function on the product is continuous on $X\times Y$. Since $X\times Y$ is compact, the function is bounded. $\blacksquare$
