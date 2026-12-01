---
name: Real intervals give local arc connectedness in the order topology
kind: general
concerns: {properties: [locally-arc-connected, linearly-orderable]}
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_of_intervals
---
## Statement

Let $X$ have the order topology of a linear order. If each closed interval
with distinct endpoints is homeomorphic to $[0,1]$, then $X$ is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Open order-convex sets form a neighbourhood base. If $x<y$ belong to one of
these sets, it contains the whole interval $[x,y]$. Inside the copy of
$[0,1]$ given by the hypothesis, a straight segment joins the points
corresponding to $x$ and $y$. Its image in the neighbourhood is an arc since
the parametrization and the inclusion are both injective. $\blacksquare$
