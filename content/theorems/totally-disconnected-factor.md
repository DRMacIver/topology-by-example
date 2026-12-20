---
name: Homeomorphisms descend to totally disconnected factors
kind: general
concerns:
  properties: [connected, totally-disconnected]
status: lean
lean: TopologyByExample.existsUnique_homeomorph_snd
---
## Statement

Let $A,B$ be nonempty [connected](../properties/connected.md) spaces,
and let $Y,Z$ be [totally disconnected](../properties/totally-disconnected.md).
For any homeomorphism $f:A\times Y\to B\times Z$ there is a unique
homeomorphism $g:Y\to Z$ with $g(y)=\pi_2 f(a,y)$ for all $a,y$.

## Proof

For fixed $y$, the map $a\mapsto\pi_2 f(a,y)$ has connected image,
so is constant. Thus choosing any $a$ defines $g$ continuously and
uniquely. The same construction for $f^{-1}$ gives a continuous inverse,
since one may use the first coordinate of $f(a,y)$ to evaluate it at
$g(y)$, and likewise with $f$ and $f^{-1}$ interchanged. $\blacksquare$
