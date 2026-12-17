---
name: Third comb Fort space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CombFort TopologyByExample.TallFamily.nat.lift.lift.lift
  module: TopologyByExample.Spaces.CombFort
forms:
  subject: the third comb Fort space
---
## Definition

Use the sets $X_n$ and families $\mathcal H_n$ defined for the
[first comb Fort space](../comb-fort-one/index.md).

Isolate the points of $X_3$. Add a point $p$ whose neighbourhoods are
the complements of finite unions of members of $\mathcal H_3$. Each family
is closed under taking subsets, so these neighbourhoods are upward closed.
