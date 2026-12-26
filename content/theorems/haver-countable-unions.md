---
name: Countable unions of metric subspaces with Haver's property C
kind: general
concerns:
  properties: [metrizable, countable-dimensional]
status: lean
lean: TopologyByExample.HasPropertyC.of_countable_cover
---
## Statement

Suppose a metric space $X$ is the union of countably many subspaces
$A_m$ with [Haver's property $C$](haver-compatible-indices.md). Then
$X$ has property $C$.

## Proof

Given a sequence of open covers, assign a separate infinite subsequence
to each $A_m$. Restrict its covers to $A_m$ and apply property $C$ there.
It suffices to extend each resulting disjoint open family into $X$ while
preserving disjointness and refinement.

For each member $W$ of one such family on $A_m$, choose an ambient
cover member $U_W$ containing it. For each $y\in W$ take $r_y>0$
so that $B(y,2r_y)\subseteq U_W$ and $B(y,2r_y)\cap A_m\subseteq W$.
Replace $W$ by
$$
\bigcup_{y\in W}B(y,r_y).
$$
If balls from different members met, the distance between their centres
would be less than the sum of their radii. The centre of the smaller ball
would belong to the double of the larger ball, contradicting disjointness
on $A_m$. The enlarged families still cover all the $A_m$, as required.
$\blacksquare$
