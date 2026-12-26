---
property: countably-paracompact
when: [normal, countably-paracompact]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.countablyParacompactSpace
lean_proof: "TopologyByExample.PinchedCylinder.countablyParacompactSpace d"
---
Write $I=[0,1]$. The product $X\times\mathbb R$ is [normal](../../../theorems/normal-countably-paracompact-real-product.md) and [countably paracompact](../../../theorems/product-sigma-locally-compact-covering.md). Its product with $I$ is therefore [normal](../../../theorems/dowker-product-characterization.md).

The map $q$ is continuous and [closed](../results/closed-projection.md) with [finite fibres](../results/finite-fibres.md). Thus $q\times\mathrm{id}_I$ is closed. Indeed, if a closed set misses the fibre over $(y,t)$, its complement contains a product $U\times V$ with $U,V$ open, $q^{-1}(\{y\})\subseteq U$ and $t\in V$, by finiteness of the fibre. The product of $P(d)\setminus q(U^c)$ with $V$ is then an open neighbourhood of $(y,t)$ missing the image of the closed set.

Consequently $P(d)\times I$ is the image of a normal space under a closed continuous surjection, so it is normal by the separation argument in the [criterion for normality](../results/normality.md). Applying [Dowker's characterization](../../../theorems/dowker-product-characterization.md) to the normal space $P(d)$ shows that it is countably paracompact. $\blacksquare$
