---
name: Closed invariant sets of colours obstruct open orbits
kind: general
concerns: {properties: [open-orbits, connected, second-countable, t0]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.open_invariant
---
## Statement

For a space from the [marker construction](souslin-colours-realization.md)
with connected second-countable $T_0$ colour space $Y$,
[open orbits](../properties/open-orbits.md) imply that
every closed subset of $Y$ invariant under all homeomorphisms
of $Y$ is open.

## Proof

Let $A$ be such a closed set. Every tree homeomorphism $h$
sends sufficiently high points of $q^{-1}(A)$ into $q^{-1}(A)$
by [recovery of the colours](souslin-marker-recover-colours.md).
For every point $x$ and every neighbourhood of $x$ there are
arbitrarily high points in the neighbourhood with the same
colour as $x$. Indeed, use the finite bit tests defining a
basic neighbourhood, force the required bits on a cone and
then take a high extension with that colour. Closedness of
$q^{-1}(A)$ and continuity of $h$ therefore give the same
invariance at every point.

If orbits are open then $q^{-1}(A)$ is open as a union of
orbits. Its image $A$ is open by openness of the projection. $\blacksquare$
