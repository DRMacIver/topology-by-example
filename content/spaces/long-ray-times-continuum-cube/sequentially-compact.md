---
value: false
status: lean
lean: TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod
lean_proof: "TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay"
---
Since the [continuum cube is not sequentially compact](../continuum-cube/sequentially-compact.md), it contains a sequence $(y_n)$ with no convergent subsequence. Fix a point $p$ in the long ray. If the sequence $((p, y_n))$ had a convergent subsequence in the product, its image under the continuous second projection would be a convergent subsequence of $(y_n)$, a contradiction. Hence the product is not sequentially compact. $\blacksquare$
