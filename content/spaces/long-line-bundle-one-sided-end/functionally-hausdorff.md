---
value: true
status: lean
lean: TopologyByExample.Sides.functionallyHausdorffSpace
lean_proof: TopologyByExample.halfSides.functionallyHausdorffSpace
---
The set $H$ is [locally compact and Hausdorff](../long-line-bundle-end/results/compact-sets.md). Let $x,y\in X$ be different points. We may assume that $x\in H$. There is a continuous function $f:H\to[0,1]$ with $f(x)=1$ that vanishes outside a compact set $K$ and, if $y\in H$, at $y$. We extend it to $X$ by $f(\infty)=0$. The extension is continuous, since it vanishes on the neighbourhood of $\infty$ that belongs to $K$. Also $f(y)=0\ne f(x)$. $\blacksquare$
