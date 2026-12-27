---
name: 'Cut points of a filled Julia set'
status: lean
lean: TopologyByExample.hasCutPoint_filledJuliaSet_iff
order: 10
when: [locally-connected]
---
## Statement

Suppose $J_c$ is locally connected. Then $K_c$ has a cut point
if and only if $J_c$ is not a Jordan curve.

## Proof

As in the [retraction construction](retract.md), the exterior map extends
to the circle. Its boundary map is a continuous surjection onto $J_c$.
If $J_c$ is not a Jordan curve this surjection identifies at least two
directions. Their common image is a cut point of $K_c$, by the
[separation argument for external rays](../../../spaces/mandelbrot-boundary/results/accesses.md).
Indeed the closed fibre contains no open arc by Schwarz reflection,
so deleting it leaves at least two components of the circle. The lift on
the sphere punctured at the landing point separates their images in the
punctured filled set.

If $J_c$ is a Jordan curve then $K_c$ is a
[closed topological disc](simultaneous.md). Deleting any one point of a
disc leaves it path connected, since two remaining points can be joined
by two segments through an interior point off the two forbidden lines. $\blacksquare$
