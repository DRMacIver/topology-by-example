---
name: Filling separated holes with a prescribed displacement bound
kind: general
concerns:
  properties: [metrizable, locally-compact]
status: lean
lean: TopologyByExample.FixedPointIndex.fill_holes
---
## Statement

Let $E$ be a real normed space with [compact](../properties/compact.md)
closed balls. Fix $0<a<b$ and a set $C\subseteq E$ whose distinct points
are at least $2b$ apart. Given $\varepsilon>0$ there is $\delta>0$
with the following property.

Suppose $h$ is an open embedding into $E$ of the complement of the
closed balls of radius $a$ about the points of $C$, and
$\|h(x)-x\|<\delta$ there. There is a homeomorphism $H:E\to E$ fixing
every point of $C$, agreeing with $h$ outside the open balls of radius
$b$ about $C$, and satisfying $\|H(x)-x\|<\varepsilon$ everywhere.

## Proof

First take balls of radius $r$ with centres at least $20r$ apart,
and assume the exterior displacement is below $r/10$. Apply the
[annular extension theorem](annular-extension.md) in coordinates
$u\mapsto c+ru$ about each centre $c$. This gives a filling on
$B(c,10r)$ agreeing with the exterior map from radius $6r$ onwards,
fixing $c$ and taking $B(c,8r)$ into $B(c,9r)$.

Use the fillings on the radius-$6r$ balls and the original map
elsewhere. The result is continuous and open by agreement on the
collars. Its displacement is below $15r$. It is injective on each
radius-$10r$ ball, and the radius-$6r$ balls have disjoint images.
An exterior point mapping into $B(c,9r)$ must itself lie in $B(c,10r)$,
so there are no other collisions. Preimages of compact sets are closed
and bounded, hence compact. Thus the map is proper and has closed
image. Connectedness gives surjectivity.

For the general case take $R=(a+b)/2$ and choose $r>0$ with $r<R$,
$10r<b$ and $15r<\varepsilon$. Within each $B(c,R)$ change the radius
piecewise linearly, fixing $0$ and $R$ and carrying $a$ to $r$. These
changes, extended by the identity, give a uniformly continuous
homeomorphism $P$. Indeed, two points less than $b-R$ apart are either
both fixed or lie in a common $B(c,b)$, where a single modulus of
continuity works by compactness and translation.

Choose $\delta<b-R$ so that $P$ takes points less than $\delta$ apart
to points less than $r/10$ apart. Apply the first construction to
$PhP^{-1}$ on the exterior of the closed radius-$r$ balls. The resulting
homeomorphism already has displacement below $\varepsilon$. Outside
the open radius-$b$ balls it agrees with $h$ because $P$ fixes both
$x$ and $h(x)$ there. $\blacksquare$
