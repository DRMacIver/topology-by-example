---
name: Height on a repeated ray in a Hausdorff subspace
kind: general
concerns: {operators: [ray-resolution], properties: [t2]}
status: lean
lean: TopologyByExample.RayResolution.continuousOn_coord_of_pair
---
## Statement

Let $S$ be a [Hausdorff](../properties/t2.md) subspace of a
[ray space](../operators/ray-resolution.md). If $S$ contains
two distinct points of the ray labelled $p$, the function
$$
 h_p(q,t)=
 \begin{cases}
 t & q=p,\\
 0 & q\ne p
 \end{cases}
$$
is continuous on $S$.

## Proof

Choose basic neighbourhoods of the two points whose traces on
$S$ are disjoint. Take $d>0$ to be the smaller of their bounds.
On every ray strictly above $p$ both neighbourhoods contain all
points of height less than $d$. Thus $S$ misses all these points.

At a point labelled $p$, take basic neighbourhoods with bound $d$.
Their traces on $S$ lie wholly on the ray labelled $p$, where
$h_p$ is the ordinary height. At a point of any other label,
a basic neighbourhood with bound $\varepsilon>0$ has
$0\leq h_p<\varepsilon$ throughout. This proves continuity.
$\blacksquare$
