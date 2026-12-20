---
name: Closed kernels on compact Hausdorff domains
kind: general
concerns:
  properties: [k2-hausdorff, compact, t2]
status: lean
lean: TopologyByExample.CompactTests.kTwoHausdorff_iff_kernel
---
## Statement

A space $X$ is [$k_2$-Hausdorff](../properties/k2-hausdorff.md)
if and only if for every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $K$ and continuous
$f\colon K\to X$ the kernel
$$\{(x,y)\in K^2:f(x)=f(y)\}$$
is closed in $K^2$.

## Proof

*Closed kernels.* Take the coincidence set of the projections $K^2\to K$ followed
by $f$.

*Closed coincidence sets.* For two continuous maps $g,h\colon K\to X$
form the map on $K\sqcup K$ restricting to $g,h$ on the two
copies. This disjoint sum is compact Hausdorff. Pulling the kernel
back along the continuous map sending a point to the ordered pair
of its two copies gives the coincidence set of $g,h$. $\blacksquare$
