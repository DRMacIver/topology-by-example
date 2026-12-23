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

Local pseudometrizability is the non-$T_0$ analogue of [local metrizability](locally-metrizable.md), allowing points to be topologically indistinguishable while still requiring every point to have a neighbourhood whose topology comes from a pseudometric. It generalises both [pseudometrizable](pseudometrizable.md) and locally metrizable spaces. Every locally pseudometrizable space is locally regular, and in the [$T_0$](t0.md) setting the property reduces to local metrizability.
