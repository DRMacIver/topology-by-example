---
name: Compatible groups on homogeneous one-manifolds
kind: implication
hypotheses: [homogeneous, second-countable, t2, locally-one-euclidean, ~empty-space-property]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_oneManifold_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [homogeneous](../properties/homogeneous.md)
second-countable Hausdorff space that is
[locally one-dimensional Euclidean](../properties/locally-one-euclidean.md)
[admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Local real coordinates give local path connectedness, so the
components are open. Choose a component $C$. It is itself a
second-countable Hausdorff one-manifold and hence homeomorphic
to the [line or the circle](connected-one-manifold-characterisation.md).
In either case it carries a compatible group structure.

By homogeneity, every component is homeomorphic to $C$. The index
set $I$ of components is countable, since each contains a distinct
basic open set. Give $I$ the discrete topology. Choosing a homeomorphism
onto $C$ on each component identifies the whole space with $I\times C$.
Both directions are continuous on each open summand. Now $I$ can be
given a cyclic group structure, finite or infinite, and the product
group gives the desired structure.
