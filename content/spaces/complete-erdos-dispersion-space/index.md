---
name: Complete Erdős dispersion space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.CompleteErdosInfinity
  module: TopologyByExample.Spaces.CompleteErdosInfinityProperties
forms:
  subject: the complete Erdős dispersion space
---
## Definition

Let $E_d$ be the [dyadic presentation of complete Erdős space](../complete-erdos-space/index.md), with its norm inherited from $H = \ell^2(\mathbb{N}, \mathbb{R})$. To adjoin a point at infinity to $E_d$ inside $H \times \mathbb{R}$ while remaining closed and metrizable, define for each $x \in H$
$$h(x) = \frac{1}{1 + \lVert x \rVert_2}, \qquad F(x) = \bigl(h(x)^2 x, h(x)\bigr) \in H \times \mathbb{R}.$$
The **complete Erdős dispersion space** is
$$X = F(E_d) \cup \{p\}, \qquad p = (0, 0),$$
with the metric inherited from the product norm $\lVert (u, t) \rVert = \max(\lVert u \rVert_2, |t|)$ on $H \times \mathbb{R}$.

## Description

The space is [completely metrizable](completely-metrizable.md) and
[second countable](second-countable.md). The point $p$ is a
[dispersion point](has-dispersion-point.md): $X$ is connected, but removing
$p$ leaves a totally disconnected space. The space is
[not σ-compact](sigma-compact.md) and has
[cardinality continuum](cardinality-c.md).
