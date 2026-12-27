---
property: dim-at-most-one
value: true
when: [normal, countably-paracompact, zero-dimensional, second-countable]
status: lean
lean: TopologyByExample.PinchedCylinder.dimAtMostOne
lean_proof: "TopologyByExample.PinchedCylinder.dimAtMostOne d"
---
The second countable regular Hausdorff space $X$ is [metrizable](../../../theorems/regular-t2-second-countable-implies-metrizable.md). The [product bound](../../../theorems/product-zero-dimensional-real-line-subspace.md) gives $\dim(X\times\mathbb R)\le1$, so the [quotient bound](../results/covering-dimension.md) gives $\dim P(d)\le1$. $\blacksquare$
