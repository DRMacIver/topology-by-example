---
name: Compact sections vary continuously in the Vietoris topology
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.Projectively.continuous_sections
---
## Statement

Let $Y$ be [compact](../properties/compact.md) and $f:X\times Y\to Z$
continuous. Write $\mathcal K(Z)$ for the compact subsets of $Z$ with
the Vietoris topology. The map
$$
   e:X\to\mathcal K(Z),\qquad e(x)=f[\{x\}\times Y]
$$
is continuous.

## Proof

Each section has compact image. For open $U\subseteq Z$, subbasic open
conditions on a compact set $K$ are $K\subseteq U$ and
$K\cap U\ne\varnothing$. The preimage of the first condition under
$e$ is the complement of the projection onto $X$ of
$f^{-1}(Z\setminus U)$. This projection is closed by compactness of
$Y$. The preimage of the second condition is the projection of the
open set $f^{-1}(U)$ and is therefore open. $\blacksquare$
