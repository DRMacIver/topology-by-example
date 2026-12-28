---
name: Disjoint dense sets in crowded locally compact Hausdorff spaces
kind: implication
hypotheses: [locally-compact, t2, ~has-isolated-point]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_locallyCompact
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space without
[isolated points](../properties/has-isolated-point.md) is
[ω-resolvable](../properties/omega-resolvable.md).

## Proof

Inside any nonempty open set choose a compact neighbourhood $K$ of
one of its points. If $K$ were scattered then its nonempty interior
would have an isolated point. Since this interior is open, that point
would be isolated in the whole space.

Thus $K$ [maps continuously onto the Hilbert cube](nonscattered-compactum-hilbert-cube-image.md).
This cube is [ω-resolvable as a countable power](countable-power-nondegenerate-omega-resolvable.md),
so some [closed subspace of $K$ is ω-resolvable](compact-omega-resolvable-image.md)
and still maps onto the cube. We have found a nonempty ω-resolvable
subspace in each nonempty open set. The
[local criterion](omega-resolvable-subspace-test.md) finishes the proof.
$\blacksquare$
