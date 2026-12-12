---
name: Totally path disconnected spaces are aspherical
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: aspherical
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.asphericalSpace
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md) space is
[aspherical](../properties/aspherical.md).

## Proof

Fix a basepoint $x$ and let $n \ge 2$. A representative of an element of
$\pi_n(X,x)$ maps the cube $[0,1]^n$ continuously into $X$ and sends its
boundary to $x$. Each point of the cube can be joined to the origin by a
line segment. The image of this segment is a path in $X$, so it is constant.
Hence the whole cube maps to $x$, and $\pi_n(X,x)$ is trivial. $\blacksquare$
