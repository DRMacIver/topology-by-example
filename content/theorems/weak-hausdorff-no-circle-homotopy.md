---
name: "Positive homotopy groups in the absence of circles"
kind: general
concerns: {properties: [weak-hausdorff, aspherical, finite-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteCriteria.homotopy_of_weak_no_circle
---
## Statement

Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and
admits no continuous injection from the [circle](../spaces/circle/index.md).
For every $x\in X$ and every $n\ge 1$, $\pi_n(X,x)$ is trivial.

## Proof

Represent a class by a map of the $n$-cube taking its boundary to $x$.
Its image is [Hausdorff](weak-hausdorff-compact-hausdorff-image.md),
path connected, and still contains no circle. Hence it is
[weakly contractible](no-circle-weak-contraction.md), hence both
[simply connected](weakly-contractible-implies-simply-connected.md) and
[aspherical](weakly-contractible-implies-aspherical.md).
The cube map regarded as a map into that image therefore contracts
relative to the boundary. Compose the contraction with the inclusion. $\blacksquare$
