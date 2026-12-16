---
name: Countable ordinal interval of infinite rank
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by have := TopologyByExample.CountableRank.infinite; infer_instance"}
lean:
  type: TopologyByExample.CountableRank.Space
  module: TopologyByExample.Spaces.General.Bundle26
forms:
  subject: the countable ordinal interval of infinite rank
---
## Definition

Let $Y$ be the [space of countable ordinals](../omega-one/index.md).
For each integer $n\ge0$ let $\xi_n$ be the least point of
the $n$th [Cantor–Bendixson derivative](../../properties/finite-cantor-bendixson-rank.md)
$Y^{(n)}$. Each of these derivatives is
[nonempty](../omega-one/finite-cantor-bendixson-rank.md).
The sequence is [bounded in $Y$](../omega-one/results/countable-sets-bounded.md).
Put $\alpha=\sup_n\xi_n$ and take $X=[0,\alpha]$ with the subspace
topology.

## Description

This [countably infinite](countably-infinite.md)
[ordinal space](ordinal-space.md) has
[nonempty derivatives at every finite stage](finite-cantor-bendixson-rank.md).
