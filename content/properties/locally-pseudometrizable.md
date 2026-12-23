---
name: 'Locally pseudometrizable'
aliases: []
role: secondary
cross_ids:
  pi-base: P000144
lean: TopologyByExample.LocallyPseudoMetrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff
forms:
  adjective: 'locally pseudometrizable'
  predicate: 'is locally pseudometrizable'
  negation: 'is not locally pseudometrizable'
  plural: 'are locally pseudometrizable'
  plural_negation: 'are not locally pseudometrizable'
---
## Definition

A space is **locally pseudometrizable** if each point has a
[pseudometrizable](pseudometrizable.md) neighbourhood in the subspace topology.

## Motivation

Local pseudometrizability is [local metrizability](../theorems/locally-metrizable-implies-locally-pseudometrizable.md) without the requirement that points be distinguished, and for [T₀](../theorems/locally-pseudometrizable-t0-implies-locally-metrizable.md) spaces the two are equivalent. It holds in every [pseudometrizable](../theorems/pseudometrizable-implies-locally-pseudometrizable.md) space. The space is [first countable](../theorems/locally-pseudometrizable-implies-first-countable.md), and it is [completely regular](../theorems/regular-locally-pseudometrizable-implies-completely-regular.md) as soon as it is regular.
