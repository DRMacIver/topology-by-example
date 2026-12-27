---
name: Homotopy extension using coordinates on compact fibres
kind: general
concerns: {properties: [normal, t1, t2, compact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_proper_coordinates
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$.
Put $I=[0,1]$, $H=(A\times I)\cup(X\times\{0\})$, and let $Y$ be an
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Suppose $p:H\to Z$ and $q:Z\to Y$ are continuous.

Let $r:Z\to B$ be a proper map to a [Hausdorff](../properties/t2.md)
space, meaning a continuous closed map with
[compact](../properties/compact.md) fibres. Suppose a continuous
map $e:Z\to I^J$ separates points in each fibre of $r$, and that
$B\times I^J$ is normal. If $r\circ p$ extends continuously over
$X\times I$, so does $q\circ p$.

## Proof

The map $j=(r,e):Z\to B\times I^J$ is injective. It is proper since
its composite with the first projection is proper and the product
is Hausdorff. Indeed, for closed $F\subseteq Z$ and a point
$w\notin j(F)$, the compact image of $F\cap r^{-1}(\pi_1 w)$
has an open neighbourhood $V$ disjoint from some neighbourhood
$W$ of $w$. The closed set $r(F\setminus j^{-1}(V))$ misses
$\pi_1 w$. Removing its inverse image under $\pi_1$ from $W$
gives a neighbourhood of $w$ missing $j(F)$. Thus $j$ is a closed
embedding.

Extend $e\circ p$ by [real-valued cylinder extension](normal-cylinder-extension.md)
in each coordinate, clipping each extension to $I$. Paired with the
given extension of $r\circ p$, this extends $j\circ p$. Apply the
[closed embedding criterion](normal-homotopy-factor.md).
$\blacksquare$
