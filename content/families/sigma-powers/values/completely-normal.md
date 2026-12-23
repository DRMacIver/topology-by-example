---
property: completely-normal
when: [uncountable]
value: false
status: lean
lean: TopologyByExample.SigmaPowers.not_completelyNormal
---
In $\Sigma(I,M)$ the constant function $e$ is not a $G_\delta$ point: countably many
of its neighbourhoods [have another point in common](first-countable.md). Hence $\Sigma(I,M)$ is not
[perfectly normal](../../../properties/perfectly-normal.md). The space $M^{\mathbb N}$ is infinite, compact and metrizable, so it is
first countable and not discrete. Therefore
[the product $\Sigma(I,M)\times M^{\mathbb N}$ is not completely normal](../../../theorems/product-first-countable-not-completely-normal.md).

Since $I$ is infinite, there is a bijection between $I$ and the disjoint union of $I$ and $\mathbb N$. It identifies $\Sigma(I,M)$
with this product, because every function on $\mathbb N$ has countable support. $\blacksquare$
