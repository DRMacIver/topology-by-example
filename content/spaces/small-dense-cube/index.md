---
name: A small dense subspace of the Cantor cube of weight $2^{\mathfrak c}$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SmallDenseCube.Space
  module: TopologyByExample.Spaces.SmallDenseCube
forms:
  subject: the small dense subspace of the Cantor cube
---
## Definition

In the [Cantor cube](../cantor-cube-two-to-c/index.md) $K=\{0,1\}^{I}$ with
$I=\mathcal P(\mathbb R)$, take a dense subset $D$ of
[cardinality at most $\mathfrak c$](cardinality-at-most-c.md) with its subspace topology.

## Description

The space $D$ is [regular](regular.md) and [Hausdorff](t2.md). It satisfies
the [countable chain condition](countable-chain-condition.md). Yet
[each point has character $2^{\mathfrak c}$](results/character.md), so
[the weight exceeds $\mathfrak c$](weight-at-most-c.md).
