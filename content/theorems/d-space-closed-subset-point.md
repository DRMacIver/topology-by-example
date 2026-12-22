---
name: Closed points in closed subsets of D-spaces
kind: general
concerns: {properties: [van-douwen-d-space, has-closed-point]}
status: lean
lean: TopologyByExample.VanDouwenDSpace.closed_point
---
## Statement

Every nonempty closed subset of a
[D-space](../properties/van-douwen-d-space.md) $X$ contains a point
closed in $X$.

## Proof

Given a nonempty closed set $F$, assign $X$ to each of its points
and $X\setminus F$ to all other points. A closed discrete kernel
for this assignment must meet $F$, since the assigned neighbourhoods
of points outside $F$ miss it. Each singleton in the kernel is
closed in the kernel, hence in $X$. $\blacksquare$
