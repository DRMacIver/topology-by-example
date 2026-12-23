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

In an aspherical space all homotopy groups above the first vanish, so the fundamental group carries all the information that homotopy groups can give. Every [weakly contractible](../theorems/weakly-contractible-implies-aspherical.md) space is aspherical, and an aspherical space that is also [simply connected](simply-connected.md) is [weakly contractible](../theorems/simply-connected-aspherical-implies-weakly-contractible.md). The [circle](../spaces/circle/index.md) is aspherical without being simply connected, and the [sphere](../spaces/sphere/index.md) is simply connected without being aspherical.
