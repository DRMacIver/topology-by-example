---
name: Path components of a space with a trivial point stabilizer and a fixed-point-free symmetry
kind: general
concerns:
  properties: [open-path-components, nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.PointStabilizers.pathComponent_cover
---
## Statement

Suppose $X$ has [open path components](../properties/open-path-components.md),
a point with [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
Then there are a point $p$ and a homeomorphism $g$ of $X$ such that
every path component is that of $p$ or that of $g(p)$.
In particular there are at most two path components, and all are
homeomorphic.

## Proof

Take $p$ with trivial stabilizer and a fixed-point-free homeomorphism $f$.
Let $C$ be any path component missing $p$. It is clopen because all
path components are open. Thus $C$ [meets each orbit at most once](trivial-stabilizer-clopen-orbit-intersection.md),
so $C$ and $f[C]$ are disjoint.

Exchange these two clopen sets by $f$ and $f^{-1}$, fixing all other
points. This homeomorphism moves every point of $C$, so it must move
$p$. Hence $p\in f[C]$ and $f^{-1}(p)\in C$. We may take $g=f^{-1}$.
It carries the path component of $p$ onto that of $g(p)$.
$\blacksquare$
