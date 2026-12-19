---
value: false
status: lean
lean: TopologyByExample.CWGadgetVariants.SpherePlanePaired.hspace
---
Let $r$ collapse both attached cylinders and the interval coordinate of the prism and then project onto $S^2$. Write $B$ for this factor. Fixing the other coordinates gives a section $i$. Each fibre is path connected, since the other factors are path connected and each attachment lies in a single fibre.

Suppose there were an H-space multiplication with unit $u$ and put $e=r(u)$. Triangulate $B$ with $e$ as a vertex. By homotopy extension for the subcomplex $\{e\}$, a path in the fibre from $i(e)$ to $u$ extends to a homotopy from $i$ to a map $j$ with $j(e)=u$. Hence $rj$ is homotopic to the identity relative to $e$.

Then $(x,y)\mapsto r(j(x)\cdot j(y))$ gives an H-space structure on $B$ with unit $e$. Indeed the two unit homotopies descend by composition with $j$ and $r$ to homotopies relative to $e$ ending at $rj$. But the [two-sphere admits no such structure](../sphere/h-space.md). $\blacksquare$
