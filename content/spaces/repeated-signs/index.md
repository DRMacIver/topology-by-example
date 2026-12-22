---
name: Eventually constant signs with repeated points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RepeatedSigns.nonempty}
lean:
  type: TopologyByExample.RepeatedSigns.Space
  module: TopologyByExample.Spaces.RepeatedLocal
forms:
  subject: the space of eventually constant signs with repeated points
---
## Definition

Let $Q$ be the Kolmogorov quotient of the space $X$ of
[eventually constant signs on the even positions](../eventual-signs/index.md).
As $X$ is [countable](../eventual-signs/countable.md), we can fix an
injection $m:Q\to\mathbb N\setminus\{0\}$. Replace each $q\in Q$ by
$m(q)$ copies. The open sets are precisely the inverse images of open
sets in $Q$ under the projection.

## Description

The [compact-open topology on the homeomorphism group](compact-open-homeo-group.md)
is indiscrete. The space still has the [homotopy type](aspherical.md)
of $X$.
