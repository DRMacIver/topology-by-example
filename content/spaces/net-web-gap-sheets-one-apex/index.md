---
name: Web of nets without paths over two sheets over a Hausdorff gap with one apex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GapSheets.NetWeb {true}"
  module: TopologyByExample.Spaces.GapSheetWebs
forms:
  subject: the web of nets without paths over two sheets over a Hausdorff gap with one apex
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md), and let $E$ be the [web](../../theorems/gap-sheets-web.md) on $X$. Its edges join every point $(m,1)$ to every point $(n,0)$, every point $(n,1)$ to the apex $\infty_1$, and $e_0$ to $(0,1)$. Let $K$ be the [sine continuum network](../sine-continuum-network/index.md), with two different points $p$ and $q$ marked. The space is the [graph $G_E(X;K)$](../../glossary/metric-edge-graph.md), in which every edge in $E$ is a copy of $K$.

## Description

Only countably many points of $X$ are ends of edges. The points $e_\alpha$ with $\alpha>0$ are limits of sequences of consecutive edges, and a small neighbourhood of an apex contains only the edges that end there. The space is [connected](connected.md) and [locally connected](locally-connected.md), but it is [totally path disconnected](totally-path-disconnected.md). It is also [Fréchet–Urysohn](frechet-urysohn.md) and has [countable strong fan tightness](countable-strong-fan-tightness.md).

The space is [functionally Hausdorff](functionally-hausdorff.md) and [semiregular](semiregular.md), but it is [not regular](regular.md). It is [countably paracompact](countably-paracompact.md) but [not pseudocompact](pseudocompact.md). The space is [meagre in itself](second-category.md), and it has a [countable dispersion set](has-countable-dispersion-set.md).
