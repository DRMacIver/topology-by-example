---
name: Steady sets and the kernel of steadiness
kind: general
concerns:
  properties: [contractible, path-connected]
status: lean
lean: TopologyByExample.Dendroids.steady_iff
---
## Statement

A subset $B$ of a space $X$ is **homotopically steady** if
$B\subseteq H(X\times\{1\})$ for every continuous deformation
$H:X\times[0,1]\to X$ starting at the identity. This is equivalent
to $B\subseteq K(X)$, where $K(X)$ is the
[kernel of steadiness](dendroid-kernel.md).

## Proof

The last slices of such deformations are exactly the self-maps
homotopic to the identity. Requiring $B$ to lie in each of their
images is equivalent to requiring it to lie in the intersection.
$\blacksquare$
