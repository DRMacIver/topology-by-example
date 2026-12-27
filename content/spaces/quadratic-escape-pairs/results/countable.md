---
name: 'A countably infinite fundamental group'
status: lean
lean: TopologyByExample.QuadraticEscapePairs.cardinal_fundamentalGroup
order: 110
---
## Statement

The fundamental group at every point of $\mathcal E$ is countably infinite.

## Proof

Based loops form a subspace of the separable metric space of
continuous paths in $\mathbb C^2$ with the uniform metric.
Each loop stays a positive distance from the closed complement of
$\mathcal E$. A sufficiently close based loop is therefore homotopic
to it relative to the base point by straight segments. The homotopy
classes are disjoint open subsets of a second countable space, so
there are at most countably many. The [winding quotient](windings.md)
shows there are infinitely many. $\blacksquare$
