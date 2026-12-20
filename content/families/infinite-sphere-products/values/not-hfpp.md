---
property: homeomorphism-fixed-point-property
value: false
when: [prism]
status: lean
lean: TopologyByExample.InfiniteSphereProducts.hfpp
lean_proof: "fun h ↦ h_prism ((TopologyByExample.InfiniteSphereProducts.hfpp b o a).mp h)"
---
Choose coordinates on $S^2$ with the marked direction on the first axis.
Let $g_s$ rotate the first two coordinates through $\pi s$ and negate
the third coordinate. Extend by the identity on $B$. Then
$(y,t)\mapsto(g_{1-|2t-1|}(y),1-t)$ is a homeomorphism of the prism
interchanging its marked ends, so it extends by swapping any attached
cylinders. A fixed point would require $t=1/2$, where $g_1$ acts antipodally. $\blacksquare$
