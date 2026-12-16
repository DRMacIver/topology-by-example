---
name: A discrete sequence with two limits along the same free ultrafilter
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinUltrafilterLimits.Space
  module: TopologyByExample.Spaces.General.Bundle24
forms:
  subject: the discrete sequence with two limits along the same free ultrafilter
---
## Definition

Fix a free ultrafilter $\mathcal F$ on $\mathbb N$ and adjoin two
distinct points $p,q$ to $\mathbb N$. Declare every subset of
$\mathbb N$ open. A set containing either added point is open exactly
when its intersection with $\mathbb N$ belongs to $\mathcal F$.
These conditions are preserved by arbitrary unions and finite
intersections by upward closure of $\mathcal F$ and closure of
$\mathcal F$ under finite intersections.

## Description

This [$T_1$](t1.md) [door space](door.md) has
[a disconnected quasicomponent](connected-quasicomponents.md)
containing $p$ and $q$.
