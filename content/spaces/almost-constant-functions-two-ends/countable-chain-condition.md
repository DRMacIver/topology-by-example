---
value: true
status: lean
lean: TopologyByExample.HiddenValues.Cone.ccc
lean_proof: "fun S hS hd ↦ TopologyByExample.HiddenValues.Cone.ccc S hS hd"
---
Let $K=C\times(0,1)$, and let $J=I\cup\{*\}$ with an additional element $*$. Let $Y$ be the set of all pairs $(f,k)$ of an inner point $f$ and a function $k:J\to K$ such that $k(i)$ has the first member $f(i)$ for all $i\in I$ and $k(*)$ has the second member $h(f)$. The function $k$ determines $f$. So we may regard $Y$ as a subspace of $K^J$. It is dense by the [extension property](index.md). So it [satisfies the countable chain condition](../../theorems/ccc-dense-subspace.md), since [products of separable spaces do](../../theorems/products-separable-spaces-countable-chain-condition.md). The map $(f,k)\mapsto f$ is continuous, and its image is the set of all inner points. So this set [satisfies the countable chain condition](../../theorems/continuous-image-countable-chain-condition.md). It is dense in $X$, so $X$ also satisfies the countable chain condition. The labels have dense layers and $P$ is countable, so the countable chain condition [also holds in the layered topology](../../theorems/layered-topology-countable-chain-condition.md). $\blacksquare$
