---
name: "Closed topologist's sine curve"
aliases: [closed sine curve]
cross_ids:
  steen-seebach: [117]
  pi-base: S000114
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedTopologistsSineCurve"
  module: TopologyByExample.Spaces.Polish.Bundle02
references:
  - {source: willard, locator: "27.3(a), 27A", note: "the topologist's sine curve as a connected space that is not path connected; a variant in which the graph over x > 0 is joined to the half-line y = 0, x ≤ 0"}
forms:
  subject: the closed topologist's sine curve
---
## Definition

Let
$$G = \{(x, \sin(1/x)) : 0 < x \le 1\}$$
be the graph of $\sin(1/x)$ over $(0, 1]$, and let $L = \{0\} \times [-1, 1]$ be the
segment of the vertical axis between heights $-1$ and $1$. The **closed topologist's sine
curve** is the subset
$$\overline{S} = G \cup L$$
of the plane, with the subspace topology. As $x$ decreases to $0$ the graph oscillates ever
faster between the heights $-1$ and $1$, and it accumulates on the whole segment $L$:
[$\overline{S}$ is the closure of $G$](results/closure-of-the-graph.md).

## Description

The closed sine curve is [compact](compact.md) and
[completely metrizable](completely-metrizable.md). It is [connected](connected.md),
as the closure of the connected set $G$, but it is
[not path connected](path-connected.md): its
[path components are $G$ and $L$](results/path-components.md), and no path climbs out of
the segment onto the oscillating graph. So connectedness does not imply path connectedness,
even for compact metrizable spaces. It is also
[not locally connected](locally-connected.md), at the origin for instance, and it is
[not totally path disconnected](totally-path-disconnected.md).

Adding to $\overline{S}$ the segment $[0, 1] \times \{1\}$, which joins the top of $L$ to the
peaks of the graph, gives the
[extended topologist's sine curve](../extended-topologists-sine-curve/index.md); adding an arc
from the bottom of $L$ to the far end $(1, \sin 1)$ of the graph gives the
[Warsaw circle](../warsaw-circle/index.md). Both are path connected. Removing all of $L$
except the origin gives the [topologist's sine curve](../topologists-sine-curve/index.md).
