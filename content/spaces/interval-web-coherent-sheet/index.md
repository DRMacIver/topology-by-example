---
name: Web of intervals over the coherent sheet
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CoherentSheet.IntervalWeb"
  module: TopologyByExample.Spaces.CoherentSheetWebs
forms:
  subject: the web of intervals over the coherent sheet
---
## Definition

Let $X$ be the [coherent sheet](../coherent-sheet/index.md), let $P=\omega_1\times\mathbb N$ be its set of isolated points different from $e_0$, and let $E$ be the [web](../../theorems/coherent-sheet-web.md) on $X$. It has an edge from $x$ to $y$ for every ordered pair of different points $x,y\in P$, and an edge from $e_0$ to $(0,0)$. Let $K$ be the [unit interval](../unit-interval/index.md) $[0,1]$, with the points $p=0$ and $q=1$ marked. The space is the [graph $G_E(X;K)$](../../glossary/metric-edge-graph.md), in which every edge in $E$ is a copy of the unit interval.

## Description

The points $e_\alpha$ with $\alpha>0$ and the apex are limits of sequences of points of $P$, and any two points of $P$ are joined by edges. The space is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It has [no countable dispersion set](has-countable-dispersion-set.md).

The space is [functionally Hausdorff](functionally-hausdorff.md) and [countably paracompact](countably-paracompact.md), but it is neither [semiregular](semiregular.md) nor [pseudocompact](pseudocompact.md). It is [Fréchet–Urysohn](frechet-urysohn.md) and has [countable strong fan tightness](countable-strong-fan-tightness.md), but it is [not first countable](first-countable.md). It is [not meagre in itself](second-category.md), and it has [cardinality $\mathfrak c$](cardinality-c.md).
