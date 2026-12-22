---
name: Aspherical
aliases: ['$K(\pi, 1)$-space', 'Eilenberg–MacLane space of type $K(\pi, 1)$']
role: secondary
lean: TopologyByExample.AsphericalSpace X
lean_invariant: TopologyByExample.Homeomorph.asphericalSpace_iff
forms:
  adjective: aspherical
  predicate: is aspherical
  negation: is not aspherical
  plural: are aspherical
  plural_negation: are not aspherical
---
## Definition

A space $X$ is **aspherical** if all higher homotopy groups $\pi_n(X, x)$ with
$n \ge 2$ are trivial at every basepoint $x \in X$.

Every [contractible](contractible.md) space is aspherical, and any space
covered by an aspherical space via a covering map is again aspherical.

## Motivation

Aspherical spaces are those whose higher homotopy groups vanish, so that their homotopy type (for CW complexes) is determined entirely by their fundamental group. They include all [contractible](contractible.md) and [weakly contractible](weakly-contractible.md) spaces, as well as the circle, tori, and closed surfaces of positive genus, and they serve as classifying spaces $K(\pi, 1)$ in algebraic topology and group cohomology. Comparing asphericity with [simple connectedness](simply-connected.md) and [acyclicity](acyclic.md) separates the role of $\pi_1$ from higher-dimensional homotopy and homology.
