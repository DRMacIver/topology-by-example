---
name: Stationary graph double-fibre quotient
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.StationaryGraph.SpaceNotTS
  module: TopologyByExample.Spaces.StationaryGraphQuotients
forms:
  subject: the stationary graph double-fibre quotient
---
## Definition

Let $\tau=\mathfrak c^+$, let $\kappa=\tau^+$, and let $S$ consist of the ordinals below $\kappa$ of cofinality $\tau$. Fix a map $h:S\to[0,1]$ all of whose fibres are stationary in $\kappa$; such a map exists by the stationary-set splitting theorem. Give its graph $G$ the subspace topology from $\kappa\times[0,1]$, with the order topology on $\kappa$. At $(\alpha,h(\alpha))$, the intersections of $G$ with rectangles $(\beta,\alpha]\times V$, where $\beta<\alpha$ and $V$ is an open neighbourhood of $h(\alpha)$, form a neighbourhood base. Write $A$ and $B$ for the closed fibres over $0$ and $1$.

The **stationary graph double-fibre quotient** is the quotient of $G$ obtained by separately identifying all points of $A$ to one point and all points of $B$ to a second point. Write $q$ for the quotient map.

## Description

The quotient is [Hausdorff](t2.md), [normal](normal.md), [scattered](scattered.md) and [countably metacompact](countably-metacompact.md). Its two collapsed points [cannot be separated by a clopen set](totally-separated.md).
