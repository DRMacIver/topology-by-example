---
name: Compact neighbourhoods in a ray space
kind: general
concerns: {operators: [ray-resolution], properties: [locally-compact]}
status: lean
lean: TopologyByExample.RaySpace.locallyCompact_iff
---
## Statement

The [ray space](../operators/ray-resolution.md) $R(X)$ is
[locally compact](../properties/locally-compact.md) if and only if
for every label $p$ there are only finitely many labels $q>p$.

## Proof

*Finitely many higher rays give compact neighbourhoods.* Fix
$x=(p,t)$ and a basic neighbourhood $B(p,V,d)$. Take a closed
interval in $V$ with $t$ in its interior and choose $0<r<d$. For
each $q>p$ adjoin the segment with heights in $(0,r]$ on ray $q$.
Together with $x$ this segment is compact, since the map
$[0,r]\to R(X)$ sending $0$ to $x$ and $s>0$ to $(q,s)$ is
continuous. The resulting finite union is compact, lies in the
given neighbourhood and contains a basic neighbourhood of $x$.

*A compact neighbourhood forces finiteness.* A compact neighbourhood
of $(p,1)$ contains some $B(p,V,d)$. Its intersection with the
[closed discrete level](ray-space-countable-labels.md) of height
$d/2$ is compact and discrete, hence finite. It contains a point
of each higher ray. $\blacksquare$
