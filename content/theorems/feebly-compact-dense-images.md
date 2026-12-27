---
name: Dense continuous images of feebly compact spaces
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[feebly compact](../properties/feebly-compact.md), so is $Y$.

## Proof

Given a sequence of nonempty open sets $U_n$ in $Y$, each $f^{-1}(U_n)$
is open by continuity and nonempty by density. Choose $x\in X$ whose every neighbourhood
meets infinitely many of these inverse images. Every neighbourhood of $f(x)$ pulls back
to a neighbourhood of $x$, so it meets infinitely many $U_n$. $\blacksquare$
