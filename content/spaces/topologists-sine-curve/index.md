---
name: "Topologist's sine curve"
aliases: []
cross_ids:
  steen-seebach: [116]
  pi-base: S000113
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.TopologistsSineCurve"
  module: TopologyByExample.Spaces.Polish.Bundle02
references:
  - {source: willard, locator: "27.3(a), 27A", note: "a variant in which the graph over x > 0 is joined to the half-line y = 0, x ≤ 0: connected but not path connected"}
forms:
  subject: the topologist's sine curve
---
## Definition

Let
$$G = \{(x, \sin(1/x)) : 0 < x \le 1\}$$
be the graph of $\sin(1/x)$ over $(0, 1]$. The **topologist's sine curve** is the subset
$$S = G \cup \{(0, 0)\}$$
of the plane, with the subspace topology. Write $p = (0, 0)$ for the origin.

## Description

The topologist's sine curve is the standard example of a
[connected](connected.md) space that is [not path connected](path-connected.md). The origin is a
limit of points of the graph, but
[no path reaches it from the graph](results/path-components.md). The space is
[completely metrizable](completely-metrizable.md) and [σ-compact](sigma-compact.md), but
[not weakly locally compact](weakly-locally-compact.md): near the origin the graph
accumulates on the points $(0, y)$ with $y \ne 0$, which do not belong to $S$. It is also
[not locally connected](locally-connected.md) and
[not totally path disconnected](totally-path-disconnected.md).

[Its closure in the plane](results/closure.md) is the
[closed topologist's sine curve](../closed-topologists-sine-curve/index.md), which adds the
whole segment $\{0\} \times [-1, 1]$ and is compact.
