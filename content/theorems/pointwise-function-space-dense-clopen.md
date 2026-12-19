---
name: Clopen interpolation and density in the full product
kind: general
concerns:
  properties: [totally-separated]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.denseRange_toFun_of_totallySeparated
---
## Statement

For a [totally separated](../properties/totally-separated.md) space $X$
and any space $Y$, the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is dense in $Y^X$.

## Proof

Given $f\colon X\to Y$, it suffices to match $f$ on any prescribed
finite set. For the empty domain $f$ itself is continuous. Otherwise
start with a constant map whose value is in the range of $f$. Suppose
a continuous map already has the required values on a finite set $F$.
For a new point $x\notin F$, choose a
[clopen neighbourhood missing $F$](clopen-compact-separation.md).
Replace the map on this neighbourhood by the constant $f(x)$. This
preserves continuity and all previous values. Induction now gives
a continuous map in each basic neighbourhood of $f$. $\blacksquare$
