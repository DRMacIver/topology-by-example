---
value: true
status: lean
lean: instance
---
## Proof

Parametrize the three surfaces by $G^2$ via
$$
(a,b)\longmapsto (a,a,b),\qquad
(a,b)\longmapsto (a,b,b),\qquad
(a,b)\longmapsto (2b,a,b),
$$
respectively. The maps are continuous by
[continuity of doubling](index.md).

Let $U$ be a nonempty open subset of $X$. Its inverse image under
some parametrization contains a product of two basic progressions.
Let $m$ be the product of their moduli. By the
[closure of a Golomb progression](../golomb-space/results/multiples-in-closure.md),
every pair of positive multiples of $m$ lies in the closure of this
product. Its image therefore belongs to $\overline U$.

For two nonempty open sets take a common multiple $t$ of the two
resulting numbers $m$. If the chosen surfaces agree, use the image
of $(t,t)$. Otherwise take $(t,t,t)$ for $A,B$, $(2t,2t,t)$ for
$A,C$ and $(2t,t,t)$ for $B,C$. In each case the point is an image
of a pair of multiples of $t$ under both parametrizations, so lies
in both closures. $\blacksquare$
