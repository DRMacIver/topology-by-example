---
name: Normal products with the real line
kind: general
status: lean
lean: TopologyByExample.normalSpace_prod_real_of_countablyParacompactSpace
---
## Statement

If $X$ is [normal](../properties/normal.md) and [countably paracompact](../properties/countably-paracompact.md), then $X \times \mathbb{R}$ is normal.

## Proof

The sets $F_n = X \times [n, n + 1]$ ($n \in \mathbb{Z}$) form a closed cover of $X \times \mathbb{R}$. This cover is locally finite: for any $(x, r) \in X \times \mathbb{R}$, the open neighbourhood $X \times (\lfloor r \rfloor - 1, \lfloor r \rfloor + 2)$ meets $F_n$ only for $n \in \{\lfloor r \rfloor - 1, \lfloor r \rfloor, \lfloor r \rfloor + 1\}$.

Since $[n, n + 1]$ is homeomorphic to $I$, each $F_n$ is homeomorphic to $X \times I$, which is normal by [Dowker's characterisation of countable paracompactness](dowker-product-characterization.md). Therefore $X \times \mathbb{R}$ is normal by the theorem on [normality from a locally finite closed cover](normal-locally-finite-closed-cover.md). $\blacksquare$
