---
name: Fan with a dispersion point over two sheets over a Hausdorff gap with one apex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GapSheets.Fan {true}"
  module: TopologyByExample.Spaces.GapSheetWebs
forms:
  subject: the fan with a dispersion point over two sheets over a Hausdorff gap with one apex
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md), and let $X'=X\sqcup\{*\}$ be the [sum](../../operators/sum.md) of $X$ and a one-point space. Let $E$ be the set of edges that consists of one edge from $x$ to $*$ for every point $x=(n,l)$ and for $x=e_0$. So one edge starts at each isolated point of $X$.

Let $K$ be the union of the [rationally tilted sheets of the Knaster–Kuratowski fan](../rationally-tilted-sheets/index.md), let $q$ be its [dispersion point](../rationally-tilted-sheets/has-dispersion-point.md), and let $p$ be another point of $K$. The space is the [graph $G_E(X';K)$](../../glossary/metric-edge-graph.md), in which every edge in $E$ is a copy of $K$ whose dispersion point is identified with $*$.

## Description

The space is connected, and $*$ is a [dispersion point](has-dispersion-point.md). It is [Fréchet–Urysohn](frechet-urysohn.md) and has [countable strong fan tightness](countable-strong-fan-tightness.md).

The space is [functionally Hausdorff](functionally-hausdorff.md) and [semiregular](semiregular.md), but it is [not regular](regular.md). It is [countably paracompact](countably-paracompact.md) and [separable](separable.md), but it is [not pseudocompact](pseudocompact.md). It is [meagre in itself](second-category.md).
