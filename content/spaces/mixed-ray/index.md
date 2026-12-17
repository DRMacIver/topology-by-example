---
name: Real line with a lower-ray positive half
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MixedRay
  module: TopologyByExample.Spaces.MixedRay
forms:
  subject: the real line with a lower-ray positive half
---
## Definition

Equip $\mathbb R$ with the topology whose open sets are the Euclidean open sets $U$ satisfying
$[0,y]\subseteq U$ whenever $y\geq 0$ belongs to $U$. Thus the negative half-line has its
usual topology, and a neighbourhood of a positive point contains every nonnegative point below
it.

## Description

The space is [completely normal](completely-normal.md), [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md). It is [T₀](t0.md) and
[has a closed point](has-closed-point.md), although the singleton at zero
[is not closed](t1.md). The open cover by bounded initial intervals shows that it
[fails countable metacompactness](countably-metacompact.md).
