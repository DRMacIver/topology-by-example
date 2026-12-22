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

Semilocal contractibility relaxes [local contractibility](locally-contractible.md) by allowing the contracting homotopy of a neighbourhood to move through the ambient space $X$ rather than staying inside the neighbourhood itself. It is strictly stronger than [semilocal simple connectedness](semilocally-simply-connected.md) and holds for every [contractible](contractible.md) space as well as for manifolds and CW complexes. The distinction between local and semilocal contractibility arises in spaces with wild local geometry, such as cones over non-locally-contractible spaces.
