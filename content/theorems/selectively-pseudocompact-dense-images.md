---
name: 'Dense continuous images of selectively pseudocompact spaces'
kind: general
concerns:
  properties: [selectively-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[selectively pseudocompact](../properties/selectively-pseudocompact.md), so is $Y$.

## Proof

Given nonempty open sets $U_n\subseteq Y$, their preimages are open by
continuity and nonempty by density. Choose $x_n\in f^{-1}[U_n]$ with a
cluster point $x\in X$. Then $f(x_n)\in U_n$, and every neighbourhood
of $f(x)$ pulls back to a neighbourhood of $x$. Thus $f(x)$ is a
cluster point of the chosen images. $\blacksquare$
