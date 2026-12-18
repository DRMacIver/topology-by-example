---
name: "Extended topologist's sine curve"
aliases: []
cross_ids:
  steen-seebach: [118]
  pi-base: S000115
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ExtendedTopologistsSineCurve"
  module: TopologyByExample.Spaces.SparseTwin005
forms:
  subject: the extended topologist's sine curve
---
## Definition

Let
$$G = \{(x, \sin(1/x)) : 0 < x \le 1\}$$
be the graph of $\sin(1/x)$ over $(0, 1]$, let $L = \{0\} \times [-1, 1]$, and let
$H = [0, 1] \times \{1\}$ be the horizontal segment at height $1$. The **extended
topologist's sine curve** is the subset
$$T = G \cup L \cup H$$
of the plane, with the subspace topology. It is the
[closed topologist's sine curve](../closed-topologists-sine-curve/index.md) $G \cup L$
together with the segment $H$, which touches the graph at every peak, the points
$(1/(\pi/2 + 2n\pi), 1)$, and meets $L$ at $(0, 1)$.

## Description

The segment $H$ supplies the arcs that the closed sine curve lacks, so $T$ is [injectively path connected](injectively-path-connected.md) (and hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md)). It is still [not locally connected](locally-connected.md): every point of $H$ is at height $1$, so $T$ and the closed sine curve have the same points at distance less than $1$ from the origin. So injective path connectedness and path connectedness do not imply local connectedness, even for [compact](compact.md) [completely metrizable](completely-metrizable.md) spaces.

The [Warsaw circle](../warsaw-circle/index.md) has the same properties; it closes the closed sine curve up with an arc instead of the segment $H$.
