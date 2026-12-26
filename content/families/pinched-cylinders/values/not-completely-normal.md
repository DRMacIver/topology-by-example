---
property: completely-normal
when: [not-perfectly-normal]
value: false
status: lean
lean: TopologyByExample.PinchedCylinder.not_completelyNormalSpace
lean_proof: "TopologyByExample.PinchedCylinder.not_completelyNormalSpace d h_not_perfectly_normal"
---
The [part below zero](../results/open-part.md) is a copy of $X\times(-\infty,0)$. The second factor contains a sequence of distinct points converging to $-1$. Since $X$ is not perfectly normal, [this product is not completely normal](../../../theorems/katetov-product-not-completely-normal.md). Complete normality is hereditary, so $P(d)$ fails it too. $\blacksquare$
