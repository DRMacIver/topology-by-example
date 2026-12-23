---
name: Locally contractible
role: secondary
cross_ids:
  pi-base: P000223
lean: TopologyByExample.LocalHomotopy.LocalContractible (X)
lean_invariant: TopologyByExample.LocalHomotopy.LocalContractible.congr
forms:
  adjective: locally contractible
  predicate: is locally contractible
  negation: is not locally contractible
  plural: are locally contractible
  plural_negation: are not locally contractible
---
## Definition

A space is **locally contractible** if it has a basis of open
[contractible](contractible.md) sets. In particular, the contractible
neighbourhoods in this definition must be open.

## Motivation

In a locally contractible space every point has arbitrarily small contractible neighbourhoods. This holds in every [CW-complex](../theorems/cw-complex-implies-locally-contractible.md) and in every [locally Euclidean](../theorems/locally-euclidean-implies-locally-contractible.md) space. It implies [local simple connectedness](../theorems/locally-contractible-implies-locally-simply-connected.md) and the [$LC$](../theorems/locally-contractible-implies-lc.md) condition. The [Hawaiian earring](../spaces/hawaiian-earring/index.md) is not locally contractible. Neither is the [comb space](../spaces/comb-space/index.md), although it is contractible.
