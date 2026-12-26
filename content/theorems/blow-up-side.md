---
name: The side projection of the blow-up of a point
kind: general
concerns: {properties: [compact, topological-manifold]}
status: lean
lean: TopologyByExample.BlowUp.side_over
---
## Statement

Let $M$ be compact Hausdorff and let $b$ map the closed unit ball
of $\mathbb C^n$, $n\ge 1$, continuously into $M$. Use the maximum
norm. Assume that $b$ is injective on the interior, that the interior
maps onto an open set $U$ and that the boundary maps outside $U$.

Write $o=[1:0:\cdots:0]$ in
[complex projective space](../families/complex-projective-spaces/index.md).
Form $B\subseteq M\times\mathbb{CP}^n$ from the points
$$
(x,o)\quad(x\notin U),\qquad
(b(tu),[t:(1-t)u])\quad(\|u\|=1,\ 0\le t\le 1).
$$
Give $B$ the subspace topology and call it the *blow-up* at $b(0)$.
Write $d,p$ for its projections to $M,\mathbb{CP}^n$ respectively.
The side projection $p$ restricts to a homeomorphism from
$d^{-1}(U)$ onto $\mathbb{CP}^n\setminus\{o\}$.

## Proof

The space $B$ is compact, being the union of two compact images.
For $[s:v]\ne o$, set $t=|s|/(|s|+\|v\|)$. If $s\ne0$, the
unique unit vector for the displayed formula is
$u=(v/s)/\|v/s\|$. If $s=0$, the point over $[s:v]$ has first
coordinate $b(0)$ regardless of the unit representative chosen
for $v$. This gives one point in each fibre away from $o$.
The continuous surjection $p$ is closed by compactness and the
Hausdorff property. Restricting to the full preimage of
$\mathbb{CP}^n\setminus\{o\}$ still gives a closed map, so the
bijection is a homeomorphism. $\blacksquare$
