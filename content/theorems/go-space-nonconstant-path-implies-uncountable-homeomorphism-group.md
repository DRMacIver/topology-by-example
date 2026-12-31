---
name: 'A path in a generalized ordered space gives uncountably many homeomorphisms'
kind: implication
hypotheses: [go-space, ~totally-path-disconnected]
conclusion: ~countable-homeomorphism-group
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.not_countableHomeomorphismGroup
---
## Statement

If a [generalized ordered space](../properties/go-space.md) contains
[a path between distinct points](../properties/totally-path-disconnected.md),
its [homeomorphism group is uncountable](../properties/countable-homeomorphism-group.md).

## Proof

The path image $P$ is compact, connected, separable and nondegenerate.
It inherits convex neighbourhood bases, so it is
[linearly orderable](go-space-connected-implies-linearly-orderable.md)
and [embeds in the real line](connected-linearly-orderable-separable-implies-embeddable-in-real-line.md).
Its image there is a nondegenerate compact interval. Moreover $P$
[has nonempty interior](go-space-nowhere-locally-compact-imply-totally-disconnected.md)
in the ambient space. Under the embedding this interior is relatively
open in the interval, so it contains an open interval. Pulling back,
we have an open copy of $\mathbb R$ in the space.

Use real coordinates on that copy. For $0<t<1$, send $0$ to $t$,
fix $-1$ and $1$, interpolate linearly on each half of $[-1,1]$
and fix every other point. This gives a homeomorphism of the line.
It and its inverse extend by the identity, since the image of
$[-1,1]$ is compact and hence closed in the
[Hausdorff ambient space](go-space-implies-t2.md). The extensions
take $0$ to distinct points as $t$ varies. $\blacksquare$
