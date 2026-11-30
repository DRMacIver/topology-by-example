---
name: A dense subspace of the Niemytzki plane
status: lean
lean: TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
order: 1
---
## Statement

The inclusion of $X$ into the [Niemytzki plane](../../niemytzki-plane/index.md) $N$ is a
homeomorphism onto its image, and its image is dense in $N$.

## Proof

The topology of $X$ is the subspace topology from $N$, so the inclusion is a homeomorphism onto its
image. The image contains the open half-plane $H$, which is dense in $N$: a nonempty open set of $N$
either contains a point of $H$ or contains a point $(x, 0)$, and then some disc $D_r(x)$, which lies
in $H$. $\blacksquare$
