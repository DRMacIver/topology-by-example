---
name: 'Dense continuous images of selectively sequentially pseudocompact spaces'
kind: general
concerns:
  properties: [selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md), so is $Y$.

## Proof

Pull back the sequence of nonempty open sets $U_n\subseteq Y$. Their
preimages are open by continuity and nonempty by density. Choose points
$x_n\in f^{-1}[U_n]$ with a convergent subsequence. The points $f(x_n)$
belong to $U_n$, and the corresponding subsequence converges by continuity. $\blacksquare$
