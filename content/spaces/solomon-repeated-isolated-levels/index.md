---
name: Solomon space with repeated isolated levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SolomonVariant.Space
  module: TopologyByExample.Spaces.General.Bundle16
forms:
  subject: the Solomon space with repeated isolated levels
---
## Definition

Let $S$ be [Solomon’s scattered space](../solomon-scattered/index.md), let $D$ be its set of isolated interval points, and let $K=\mathbb N\cup\{\infty\}$ be the one-point compactification of discrete $\mathbb N$. In $S\times K$ take the subspace
$$
Y=(D\times\mathbb N)\cup((S\setminus D)\times\{\infty\}).
$$
The height of a point of $Y$ is the height of its first coordinate. Write $o$ for the apex of $S$.

## Description

The space is [scattered](scattered.md), [totally separated](totally-separated.md) and [countably metacompact](countably-metacompact.md). The point $(o,\infty)$ admits [no clopen neighbourhood contained in the upper half of the height range](zero-dimensional.md).
