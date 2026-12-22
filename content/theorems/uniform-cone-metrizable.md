---
name: Uniform-height cones preserve metrizability
kind: transfer
operator: uniform-cone
rule: all-implies
property: metrizable
status: lean
lean: TopologyByExample.UniformCone.metric_of_base
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a [metrizable](../properties/metrizable.md) space is metrizable.

## Proof

The cone over the empty space is a singleton. Otherwise, choose a compatible metric on $X$ and give $X\times[0,1]$ the maximum product metric $d$. Identify the points of the bottom face as a single point and equip the resulting set with the following metric. The distance between the images of $u=(x,s)$ and $w=(y,t)$ is
$$
\min\{d(u,w),s+t\}.
$$
This vanishes precisely for equal representatives or two points of the bottom face. For the triangle inequality, two direct steps have total length at least $d(u,w)$. If either step goes through the bottom face, the total length is at least $s+t$, since height changes by at most the direct distance.

Balls at the apex are exactly the uniform strips. At a point of positive height $s$, balls of radius less than $s$ agree with product balls. This gives the required topology. $\blacksquare$
