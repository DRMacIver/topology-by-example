---
name: Uniform metric bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MetricBridge.Uniform
  module: TopologyByExample.Theorems.MetricBouquet
forms:
  subject: the uniform metric bridge tree
---
## Definition

Restrict the [fan bridge tree](../fan-bridge-tree/index.md) (indexed by
$I=\omega_1\times\mathbb N$ with a fixed uniform ultrafilter $\mathcal F$)
to the small measurable cube $M\subseteq 2^{\mathcal P(I)}$ of the
[small fan test tree](../small-fan-test-tree/index.md).
Retain the apexes; at each retained vertex keep the children labelled by
points of $M$ and the test blocks whose sequence terms and limit all lie in $M$.
Give the resulting subtree the subspace topology.

## Description

The subspace inherits [metrizability](metrizable.md) while keeping
[biconnectedness](biconnected.md) and [cardinality at most $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
The uniform index rules out any [countable dispersion set](has-countable-dispersion-set.md)
and hence any [dispersion point](has-dispersion-point.md).
It is [meagre](second-category.md) and [not Lindelöf](lindelof.md).
