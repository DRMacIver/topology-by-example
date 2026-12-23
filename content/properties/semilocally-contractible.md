---
name: Semilocally contractible
role: secondary
cross_ids:
  pi-base: P000239
lean: TopologyByExample.LocalHomotopy.SemiContractible (X)
lean_invariant: TopologyByExample.LocalHomotopy.SemiContractible.congr
forms:
  adjective: semilocally contractible
  predicate: is semilocally contractible
  negation: is not semilocally contractible
  plural: are semilocally contractible
  plural_negation: are not semilocally contractible
---
## Definition

A space $X$ is **semilocally contractible** if each point has a neighbourhood
$U$ for which the inclusion $U \hookrightarrow X$ is homotopic to a constant map.

## Motivation

Each point of a semilocally contractible space has a neighbourhood that can be contracted within the whole space. This holds in every [contractible](contractible.md) space, whatever its local structure, and in every [$LC$](../theorems/lc-implies-semilocally-contractible.md) space. The property implies [semilocal simple connectedness](../theorems/semilocally-contractible-implies-semilocally-simply-connected.md) and that [path components are open](../theorems/semilocally-contractible-implies-open-path-components.md). The [comb space](../spaces/comb-space/index.md) is semilocally contractible but not even locally connected.
