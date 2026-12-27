---
name: 'Dense continuous images of sequentially pseudocompact spaces'
kind: general
concerns:
  properties: [sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[sequentially pseudocompact](../properties/sequentially-pseudocompact.md), so is $Y$.

## Proof

Each nonempty open set $U_n\subseteq Y$ has nonempty open preimage.
Choose a point $x\in X$ and a subsequence of the preimages eventually
meeting each neighbourhood of $x$. Every neighbourhood of $f(x)$ pulls
back to a neighbourhood of $x$, so it meets all but finitely many of the
corresponding $U_n$. $\blacksquare$
