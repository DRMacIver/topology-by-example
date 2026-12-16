---
name: Cohen's modified ordinal plank
cross_ids:
  pi-base: S000207
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CohenModifiedPlank
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
references:
  - {source: pi-base, locator: S000207}
forms:
  subject: Cohen's modified ordinal plank
---
## Definition

Let $X = \omega_1 \times (\omega_1 + 1)$, where $\omega_1$ is the first uncountable ordinal, and call $E = \omega_1 \times \{\omega_1\}$ the *top edge* of $X$. The topology on $X$ refines the product of the order topologies on $\omega_1$ and $\omega_1 + 1$ by making every point $(\alpha, \delta)$ with $\delta < \omega_1$ isolated, while leaving the neighbourhood filter of every point on $E$ unchanged. Explicitly, each point $(\alpha, \delta)$ with $\delta < \omega_1$ has the singleton $\{(\alpha, \delta)\}$ as a neighbourhood base; each point $(\alpha, \omega_1) \in E$ with $\alpha > 0$ has a neighbourhood base consisting of the rectangles
$$(\beta, \alpha] \times (\gamma, \omega_1], \qquad \beta < \alpha, \quad \gamma < \omega_1,$$
and $(0, \omega_1)$ has a neighbourhood base consisting of $\{0\} \times (\gamma, \omega_1]$ for $\gamma < \omega_1$. These neighbourhoods form a [clopen neighbourhood base](results/neighbourhoods.md).

## Description

The space is [completely normal](completely-normal.md), [zero-dimensional](zero-dimensional.md), [scattered](scattered.md) and [Hausdorff](t2.md). It is [countably paracompact](countably-paracompact.md), but [not metacompact](metacompact.md) and [not fully T₄](fully-t4.md). The top edge $E$ is a [closed copy of $\omega_1$](results/top-edge.md), and every point on $E$ [lacks a compact neighbourhood](weakly-locally-compact.md) and [has no countable neighbourhood base](first-countable.md). The space has [cardinality $\aleph_1$](results/cardinality.md).
