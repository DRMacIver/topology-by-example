---
name: The same projective covering properties on both sides of an inducing surjection
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-rothberger, projectively-hurewicz, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.induced_iff
---
## Statement

Suppose $p:X\to Y$ is onto and the open sets of $X$ are precisely
preimages of open sets of $Y$. Then $X$ and $Y$ agree on
[all five projective covering properties](projective-selection-continuous-images.md).

## Proof

All five pass from $X$ to $Y$ by continuity. Conversely, for a
continuous surjection $f:X\to Z$ onto a separable metrizable space,
two points in the same fibre of $p$ belong to the same open sets and
therefore have the same image under $f$. Write $f=g\circ p$. For every
open $V$ in $Z$, the set $p^{-1}(g^{-1}(V))$ is open, hence the preimage
of an open set in $Y$. Surjectivity gives that $g^{-1}(V)$ is this
open set. Therefore $g$ is a continuous surjection onto $Z$. $\blacksquare$
