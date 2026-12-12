---
name: A continuous injection from the plane obstructs local orderability
kind: general
concerns: {properties: [locally-orderable]}
status: lean
lean: TopologyByExample.LocallyOrderableSpace.not_of_plane
---
## Statement

If there is a continuous injection $f\colon \mathbb{R}^2 \to X$, then $X$ is not locally orderable.

## Proof

Suppose $f(0)$ has a linearly orderable neighbourhood $U$. Its preimage
contains a small circle about the origin. Choose three points of the circle
and remove the one whose image is in the middle in the order on $U$. The
punctured circle is connected, being homeomorphic to a line. Yet its image
meets both open rays determined by the removed image point and lies in
their union, a contradiction. $\blacksquare$
