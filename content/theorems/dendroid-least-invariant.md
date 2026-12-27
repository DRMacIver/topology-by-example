---
name: A least invariant set in a dendroid with empty kernel
kind: general
concerns:
  properties: [arc-connected, compact, connected]
status: lean
lean: TopologyByExample.Dendroids.least_invariant
---
## Statement

In a dendroid $X$ with empty [kernel of steadiness](dendroid-kernel.md),
there is a set $L$ of at least two points which equals the
[orbit](dendroid-common-orbit.md) of each of its points and is
contained in every nonempty $A\subseteq X$ with $O(x)\subseteq A$
for all $x\in A$.

## Proof

Take $p$ on an [arc common to all orbits](dendroid-common-orbit.md)
and put $L=O(p)$. It contains that arc. Composition preserves
being homotopic to the identity, so $x\in O(p)$ gives
$O(x)\subseteq O(p)$. Since $p\in O(x)$ we also have the reverse
inclusion. Every such $A$ contains $p$ and hence $L$.
$\blacksquare$
