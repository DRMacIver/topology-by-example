---
name: Small paths in the thickened parameter space
kind: general
concerns:
  properties: [locally-path-connected, path-connected]
status: lean
lean: TopologyByExample.GateRigid.locallyPathConnectedSpace
---
## Statement

The [rigid parameter space](../spaces/rigid-parameter-space/index.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

Take a basic neighbourhood of a point $b$. It prescribes a
neighbourhood $V$ of its parameter sequence and neighbourhoods $U_j$
of finitely many extra coordinates. For each such $j$, nearby values
can be joined to the central value within $U_j$ in the cylinder
$S^1\times\mathbb C$. Moreover, when a nearby value is on the
embedded circle $L=\{(z^2,z):z\in S^1\}$, the path may be chosen in
$U_j\cap L$. Indeed $L$ is locally path connected and closed, so
a central value outside $L$ has a neighbourhood missing $L$.

Start at a sufficiently close point $b'$ and leave its parameters
fixed. Move the finitely many controlled coordinates to the central
values along these paths, staying on $L$ whenever the parameters
require it. Move every other coordinate to $(1,1)$ along a path in
its allowed set. This is possible since both the cylinder and $L$
are path connected. The product topology permits all these motions
simultaneously. Make the same adjustment starting at $b$.

The two adjusted points have identical extra coordinates. Interpolate
their parameter sequences linearly. Every extra coordinate outside
$L$ requires a parameter to lie in a fixed interval, which holds
along the segment because it holds at both ends. The segment stays in
$V$ for $b'$ sufficiently close to $b$, by continuity of interpolation
and compactness of the time interval. Concatenating the three paths
joins $b'$ to $b$ in the given neighbourhood. $\blacksquare$
