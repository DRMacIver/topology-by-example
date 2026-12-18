---
name: Countable metric bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MetricBridge.Countable
  module: TopologyByExample.Theorems.MetricBouquet
forms:
  subject: the countable metric bridge tree
---
## Definition

Perform the [fan bridge tree construction](../fan-bridge-tree/index.md) with
index set $I=\mathbb N$ and a fixed free ultrafilter $\mathcal F$ on $\mathbb N$,
then restrict to the small measurable cube $M\subseteq 2^{\mathcal P(\mathbb N)}$
of the [countable-apex fan tree](../countable-apex-fan-tree/index.md).
Retain the apexes; at each retained vertex keep the children labelled by
points of $M$ and the test blocks whose sequence terms and limit all lie in $M$.
Give the resulting subtree the subspace topology.

## Description

The subspace inherits [metrizability](metrizable.md) while keeping
[biconnectedness](biconnected.md) and [cardinality $\mathfrak c$](cardinality-c.md).
The countably many apexes form a [countable dispersion set](has-countable-dispersion-set.md),
yet [no single point disperses the space](has-dispersion-point.md).
It is [meagre](second-category.md) and [not Lindelöf](lindelof.md).
