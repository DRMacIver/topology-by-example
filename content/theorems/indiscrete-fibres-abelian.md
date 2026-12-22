---
name: When the homeomorphism group of a space with indiscrete fibres is abelian
kind: general
concerns: {properties: [t0, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.IndiscreteFibres.abelian_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over a [T₀ space](../properties/t0.md) $X$.
Let $G$ consist of the homeomorphisms $d$ of $X$ satisfying
$m_{d(x)}=m_x$ for every $x$.

The homeomorphism group of $Y$ is
[abelian](../properties/abelian-homeomorphism-group.md)
if and only if $G$ is abelian and every $x$ with $m_x>1$
is fixed by all of $G$ and has $m_x=2$.

## Proof

The [action on the fibres](indiscrete-fibres-fixed-points.md)
maps the homeomorphism group of $Y$ onto $G$. If the former
is abelian, so is $G$. A transposition within any fibre is
a homeomorphism. Its support must be preserved by every
homeomorphism commuting with it. Thus a fibre of size two
is invariant. A larger fibre is impossible, since two
transpositions sharing just one point do not commute.

Conversely, two homeomorphisms of $Y$ act in either order
with the same result on singleton fibres because $G$ is
abelian. On each remaining fibre they act as permutations
of a fixed two-point set, so they commute there as well. $\blacksquare$
