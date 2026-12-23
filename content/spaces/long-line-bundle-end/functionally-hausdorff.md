---
value: true
status: lean
lean: TopologyByExample.Sides.functionallyHausdorffSpace
lean_proof: TopologyByExample.lineSides.functionallyHausdorffSpace
---
The set $E$ is [locally compact and Hausdorff](results/compact-sets.md). Let $x,y\in X$ be different points. We may assume that $x\in E$. There is a continuous function $f:E\to[0,1]$ with $f(x)=1$ that vanishes outside a compact set $K$ and, if $y\in E$, at $y$. We extend it to $X$ by $f(\infty)=0$. The extension is continuous, since it vanishes on the neighbourhood of $\infty$ that belongs to $K$. Also $f(y)=0\ne f(x)$. $\blacksquare$
