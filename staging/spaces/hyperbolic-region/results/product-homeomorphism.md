---
name: Straightening the hyperbolic boundary
status: lean
lean: TopologyByExample.HyperbolicRegion.productHomeomorph
---
## Statement

The map
$$h:A\longrightarrow(\mathbb R\setminus\{0\})\times[1,\infty),
\qquad h(x,y)=(x,xy),$$
is a homeomorphism.

## Proof

Every point of $A$ has $x\ne0$, and $xy\geq1$, so the map takes values in the
stated product. Its inverse is $(x,t)\mapsto(x,t/x)$. The two formulas are
inverse to each other, and both maps are continuous on their domains because
the denominator never vanishes. $\blacksquare$
