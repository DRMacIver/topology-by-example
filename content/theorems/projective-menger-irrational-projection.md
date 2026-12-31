---
name: An irrational interval obstruction to the projective Menger property
kind: general
concerns: {properties: [normal, projectively-menger]}
status: lean
lean: TopologyByExample.RudinDiagonal.irrational_obstruction
---
## Statement

Let $J=(0,1)$ and $p:X\to J\times\mathbb R$ be a continuous map
from a [normal](../properties/normal.md) space whose image contains
$J\times\{0\}$. Put $B=p^{-1}(J\times\{0\})$. If every fibre over
a rational point of the axis is open in $B$, then $X$ is not
[projectively Menger](../properties/projectively-menger.md).

## Proof

Put $P=J\setminus\mathbb Q$ and $S=p^{-1}(P\times\{0\})$.
The omitted rational fibres are open in $B$, so $S$ is closed in
$B$, hence in $X$. It is a $G_\delta$ as the inverse image of a
$G_\delta$ in the metric target.

The [projective Menger property passes to closed $G_\delta$ subspaces
of a normal space](projective-closed-gdelta-normal.md).
The first coordinate maps $S$ continuously onto $P$. The map $x\mapsto(2x-1)/(1-|2x-1|)$ is a homeomorphism
of $J$ onto $\mathbb R$ preserving rationality in both directions.
It identifies $P$ with the irrationals, homeomorphic to
[Baire space](../spaces/baire-space/index.md).
This separable metrizable space is not Menger. Indeed, for each $n$ use
the open cover by the sets $\{x\in\mathbb N^{\mathbb N}:x(n)<m\}$,
$m\in\mathbb N$. Given finite selections, let $b(n)$ be the largest
selected $m$ in cover $n$, or zero for an empty selection. Then $b$
is outside every selected set. $\blacksquare$
