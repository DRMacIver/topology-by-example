---
name: Successors of countable limit ordinals
aliases: []
family: discrete-spaces
hypothesis:
- uncountable
hypothesis_phrase: $X$ is uncountable
order: 4
witness:
  X: TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
witness_proofs:
  uncountable: TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
example: the successors of nonzero countable limit ordinals
example_name: successors of countable limit ordinals
cross_ids:
  steen-seebach:
  - 44
construction: base
lean:
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: the successors of countable limit ordinals
references:
- source: steen-seebach-2e
  locator: Example 44, p. 70
  note: successors of countable limit ordinals with the induced topology
---
## Definition

Let $L$ be the set of successor ordinals $\alpha + 1 < \omega_1$ for which $\alpha$ is a
nonzero limit ordinal, equipped with the subspace topology inherited from the order topology on
[$\omega_1$](../omega-one/index.md). Every successor ordinal $\alpha + 1$ is isolated in
$\omega_1$, being the open interval $\{s : \alpha < s < \alpha + 2\}$, so the induced topology
on $L$ is discrete.

## Description

The space is [discrete](../../families/discrete-spaces/values/discrete.md), hence
[metrizable](../../theorems/discrete-implies-metrizable.md), and has
[cardinality $\aleph_1$](results/cardinality.md), so it is
[uncountable](../../families/discrete-spaces/values/uncountable.md) and not Lindelöf. Its
cardinality is [at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), while whether it has
[cardinality $\mathfrak{c}$](cardinality-c.md) or
[cardinality strictly less than $\mathfrak{c}$](cardinality-less-than-c.md) depends on the
[continuum hypothesis](../../axioms/ch.md).
