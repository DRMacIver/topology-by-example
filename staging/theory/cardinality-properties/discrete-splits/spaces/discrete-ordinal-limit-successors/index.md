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

Let $L$ be the set of points $\alpha+1<\omega_1$ for which $\alpha$ is a nonzero limit ordinal. Give $L$ the subspace topology from the order topology on $\omega_1$. Each successor ordinal is isolated in $\omega_1$, so this topology is discrete.
