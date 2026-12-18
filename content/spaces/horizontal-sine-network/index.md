---
name: Sine continuum network with a horizontal Bernstein section
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HorizontalSineNetwork.Space
  module: TopologyByExample.Spaces.HorizontalSineNetwork
forms:
  subject: the sine continuum network with a horizontal Bernstein section
---
## Definition

Let $X$ be the [sine continuum network](../sine-continuum-network/index.md) in $E=\mathbb R\times Y$, where $Y=C(K,\mathbb R)$ for the iterated radial sine continuum $K$.
Take the [partial Bernstein graph](../../theorems/bernstein-graph-meets.md) $G\subseteq E$.
On the horizontal line through the zero function, add the points of $G$ to the network. Give the union
$$
Z=X\cup\bigl(G\cap(\mathbb R\times\{0\})\bigr)
$$
the subspace topology from $E$.

## Description

The horizontal section meets every uncountable closed subset of the line, yet each [path in $Z$ is constant](totally-path-disconnected.md).
Together these facts rule out a [countable compact cover](sigma-compact.md) of $Z$.
The enlarged network remains [meagre](second-category.md), [connected](connected.md) and [locally connected](locally-connected.md), and it still has a [countable dispersion set](has-countable-dispersion-set.md).
