---
name: Real line
aliases: ['$\mathbb{R}$', Euclidean line, real numbers]
cross_ids:
  steen-seebach: [28]
  pi-base: S000025
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RealLine.nonempty}
lean:
  type: ℝ
  module: TopologyByExample.Spaces.RealAndMetric.Bundle03
references:
  - {source: willard, locator: "26.9", note: "the real line is connected"}
forms:
  subject: the real line
---
## Definition

The **real line** is the set $\mathbb{R}$ of real numbers with the topology of
the metric $d(x, y) = |x - y|$: a set $U$ is open when every $x \in U$ has some
$\varepsilon > 0$ with $(x - \varepsilon, x + \varepsilon) \subseteq U$.

Equivalently, the topology is the order topology of the usual order, with the
open intervals $(a, b)$ as a base. Each ball $B(x, \varepsilon)$ is the open
interval $(x - \varepsilon, x + \varepsilon)$, and each open interval $(a, b)$
contains, about each of its points $x$, the ball of radius
$\min(x - a, b - x)$.

## Description

The real line is the benchmark among examples: it has most of the familiar good
properties, and compactness is the notable one it lacks. It is
[completely metrizable](completely-metrizable.md), since its metric is complete,
and [σ-locally compact](sigma-locally-compact.md): the closed bounded intervals
are compact, so every point has a compact neighbourhood and the line is the union
of the countably many compact sets $[-n, n]$. It is [not compact](compact.md). It
is [path connected](path-connected.md) and
[locally path connected](locally-path-connected.md), and its
[connected subsets are exactly its intervals](results/connected-subsets.md).

Being metrizable and σ-compact, hence
[Lindelöf](../../theorems/sigma-compact-implies-lindelof.md), it is second
countable, since
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md)
and
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
It is a Baire space, since
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md),
and from this it follows that [the line is uncountable](results/uncountable.md).
It is also [contractible](results/contractible.md).
