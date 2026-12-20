---
name: From ω-Menger selection on a sum to Menger selection on the product
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.SFinite.menger_product_of_sum
concerns:
  properties: [omega-menger, menger]
  operators: [sum, product]
---
## Statement

If an [ω-Menger space](../properties/omega-menger.md) $Z$ maps
continuously onto a [disjoint sum](../operators/sum.md) $X\sqcup Y$,
then the [product](../operators/product.md) $X\times Y$ is
[Menger](../properties/menger.md).

## Proof

Let $f\colon Z\to X\sqcup Y$ be the surjection. Given open covers
$\mathcal U_n$ of $X\times Y$, we may assume none has a finite
subcover. Otherwise a finite selection from that row suffices.

For each $n$, take all open sets $W$ of the sum for which
$$
(W\cap X)\times(W\cap Y)
$$
is covered by finitely many members of $\mathcal U_n$. The whole sum
does not qualify. To see that these sets form an
[$\omega$-cover](gamma-and-omega-covers.md), take a finite set of
points of the sum, with parts $A$ in $X$ and $B$ in $Y$. Cover
$A\times B$ by finitely many members of $\mathcal U_n$. Their union
contains a product $U\times V$ of open neighbourhoods of $A$ and $B$
by the tube lemma, since both are compact. Take $W=U\sqcup V$.

The inverse images under $f$ form an open $\omega$-cover of $Z$.
Select finitely many per row so that the choices together form an
$\omega$-cover. For each choice take the corresponding finite subfamily
of $\mathcal U_n$. Given $(x,y)$, choose preimages in $Z$ of $x$ and
$y$ in the respective summands. Both preimages lie in some selected
set. Its finite subfamily covers $(x,y)$. $\blacksquare$
