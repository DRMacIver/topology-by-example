---
name: Positive homotopy groups at a point of a weakly contractible path component
kind: general
concerns:
  properties: [weakly-contractible, aspherical, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.LocalHomotopy.subsingleton_homotopyGroup_of_weak_pathComponent
---
## Statement

If the path component of $x\in X$ is
[weakly contractible](../properties/weakly-contractible.md), then
$\pi_n(X,x)$ is trivial for every $n\geq 1$.

## Proof

A based map $S^n\to X$ takes values in the path component of $x$.
Its nullhomotopy there gives an extension over the closed ball, viewed
as a cone on $S^n$. Move each point of the sphere along the straight
segment to the basepoint in the ball and apply the extension. This
contracts the map while fixing its value at the basepoint.
$\blacksquare$
