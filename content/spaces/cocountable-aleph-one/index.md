---
name: 'Cocountable topology on $\omega_1$'
aliases: ['cocountable topology of cardinality $\aleph_1$']
family: cocountable-topology
hypothesis: [uncountable]
order: 0
witness: {X: TopologyByExample.OmegaOne}
example: 'the countable ordinals $\omega_1$'
example_name: 'the cocountable topology on $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Theorems.CocountableOrdinals
---
## Definition

Give the set $\omega_1$ of all countable ordinals the
[cocountable topology](../../families/cocountable-topology/index.md).
A nonempty set is open exactly when its complement is countable.

## Description

The countable initial segments of $\omega_1$ give a
[well-ordered neighbourhood base](well-based.md) at each point.
The space is [not countably tight](../../families/cocountable-topology/values/not-countable-tightness.md).
Every point lies in the closure of its complement, but no countable
subset of the complement has that point in its closure.
