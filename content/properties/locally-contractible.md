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

Local contractibility is the strongest standard local homotopy condition, asserting that the space looks homotopically trivial at arbitrarily small scales. It holds for manifolds, [CW complexes](cw-complex.md), and other geometrically tame spaces, where it guarantees that singular homology agrees with Čech and sheaf cohomology. It implies both [local path-connectedness](locally-path-connected.md) and [local simple connectedness](locally-simply-connected.md), and rules out wild local behaviour such as the Hawaiian earring.
