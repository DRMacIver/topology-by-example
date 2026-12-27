---
name: An arc in every orbit of a dendroid with empty kernel
kind: general
concerns:
  properties: [arc-connected, compact, connected]
status: lean
lean: TopologyByExample.Dendroids.common_orbit_arc
---
## Statement

Let $X$ be a dendroid whose [kernel of steadiness](dendroid-kernel.md)
is empty. For $x\in X$ write $O(x)$ for the set of $f(x)$ with
$f:X\to X$ homotopic to the identity. Some nondegenerate arc
is contained in every $O(x)$.

## Proof

By the [pairwise criterion](dendroid-kernel.md) there are two such
maps with disjoint images. Join them by a homotopy. Each time
slice remains homotopic to the identity. The
[arc common to every track](dendroid-common-track.md) therefore
lies in every $O(x)$. $\blacksquare$
