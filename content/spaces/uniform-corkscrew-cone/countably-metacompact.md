---
value: true
status: lean
lean: TopologyByExample.UniformConeCorkscrew.countablyMetacompactSpace
---
First, the height function $h : C(X) \to [0, 1]$ is continuous: for every $0 < a \le 1$, the preimages $h^{-1}([0, a)) = \{v\} \cup \bigl(X \times (0, a)\bigr)$ and $h^{-1}((a, 1]) = X \times (a, 1]$ are open in $C(X)$. Consequently, the singleton $\{v\} = h^{-1}(\{0\})$ and each slab $S_n = X \times [\frac{1}{n + 1}, 1] = h^{-1}([\frac{1}{n + 1}, 1])$ ($n \in \mathbb{N}$) are closed in $C(X)$.

The one-point subspace $\{v\}$ is countably metacompact. Each slab $S_n$ lies inside the open product subspace $X \times (0, 1]$ and therefore carries the product topology of $X$ with the compact interval $[\frac{1}{n + 1}, 1]$. Since $X$ is [countably metacompact](../tychonoff-corkscrew/countably-metacompact.md) and [products of countably metacompact spaces with compact spaces are countably metacompact](../../theorems/product-countably-metacompact-compact-factor.md), each slab $S_n$ is countably metacompact.

Together, $\{v\}$ and the slabs $S_n$ ($n \in \mathbb{N}$) form a countable closed cover of $C(X)$ by countably metacompact subspaces. By [the countable closed-cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md), $C(X)$ is countably metacompact. $\blacksquare$
