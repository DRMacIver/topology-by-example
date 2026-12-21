---
name: Menger productivity and selection on ω-Lindelöf spaces
kind: general
concerns:
  properties: [menger, omega-lindelof, omega-menger, metrizable, separable]
  operators: [product]
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.omega_of_countableSubcover
---
## Statement

Suppose the product of any two [separable](../properties/separable.md)
[metrizable](../properties/metrizable.md) [Menger](../properties/menger.md)
spaces is Menger. Then every
[$\omega$-Lindelöf](../properties/omega-lindelof.md) Menger space is
[$\omega$-Menger](../properties/omega-menger.md).

## Proof

Let $X$ be $\omega$-Lindelöf and Menger. Given a sequence of open
$\omega$-covers of $X$, take a countable $\omega$-subcover of each.
Write its members as $U_{ni}$, where $n$ indexes the covers and
$i\in\mathbb N$ indexes the members, allowing repetitions.

*Coding the covers.* Identify subsets of $\mathbb N^2$ with points of
the Cantor space $C=\{0,1\}^{\mathbb N^2}$. Put
$$
 A_x=\{(n,i):x\in U_{ni}\},\qquad
 R=\{(x,B)\in X\times C:A_x\subseteq B\}.
$$
The map $x\mapsto A_x$ need not be continuous. The relation $R$ is
closed, since its complement is the union of the open sets
$U_{ni}\times\{B:(n,i)\notin B\}$.

The [product with a compact space](product-menger-compact.md) is Menger.
Thus $R$ is Menger too. Indeed, extend each open cover of $R$ to one
of $X\times C$ by taking open representatives and adjoining the complement
of $R$. Finite selections covering the product restrict to finite
selections covering $R$. The [continuous image](selection-countable-continuous-images.md)
$Y=\pi_C(R)$ is Menger. It is metrizable, so the
[metrizable case](menger-productivity-omega.md) makes it $\omega$-Menger.

*Selecting the indices.* For each $n$ the clopen sets
$$
 V_{ni}=\{B\in Y:(n,i)\in B\},\qquad i\in\mathbb N,
$$
form an $\omega$-cover of $Y$. Each $V_{ni}$ misses $A_x$ for any
$x\notin U_{ni}$. For a finite set of points $B\in Y$ choose $x_B$
with $A_{x_B}\subseteq B$. Some $U_{ni}$ contains all these $x_B$,
so $V_{ni}$ contains all the given points.

Select finitely many members from each cover to form an $\omega$-cover
of $Y$. For each selected member take one corresponding $U_{ni}$.
If $F\subseteq X$ is finite, some selected $V_{ni}$ contains every
$A_x$ with $x\in F$. Then $F\subseteq U_{ni}$, as required.
$\blacksquare$
