---
name: Nowhere dense finite stages
status: lean
lean: TopologyByExample.MisraAllPairs.isNowhereDense_range_toLimit
---
## Statement

For every $n\in\mathbb N$, the image of $X_n$ is nowhere dense in the limit.

## Proof

The image is [closed](closed-stages.md). Let $x\in X_n$ and consider an open limit neighbourhood of its image. In $X_{n+1}$, the copy attached along $(x,x)$ has both apices identified with $x$. The preimage of the neighbourhood in that copy contains an apex neighbourhood, hence a fresh cell. That cell is outside the old-stage image. Thus no open limit neighbourhood of a point of $X_n$ lies in its image, which has empty interior. $\blacksquare$
