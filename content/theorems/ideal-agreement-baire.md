---
name: A stationary strong Choquet strategy for agreement on an ideal
kind: general
concerns:
  properties: [strongly-choquet, baire]
status: lean
lean: TopologyByExample.LuzinBoolean.Ideal.stationary
---
## Statement

Let $\mathcal I$ be an ideal of subsets of a set $J$, closed under
subsets and finite unions and containing the empty set. Give
$\mathcal P(J)$ the topology with neighbourhood bases
$$
N(x,A)=\{y\subseteq J:y\cap A=x\cap A\},\qquad A\in\mathcal I.
$$
The second player has a winning strategy in the
[strong Choquet game](../properties/strongly-choquet.md) depending only
on the current marked neighbourhood. In particular this space is
[Baire](strongly-choquet-implies-baire.md).

## Proof

For each $x\in\mathcal P(J)$ and neighbourhood $U$ of $x$, fix a single
$A(x,U)\in\mathcal I$ such that $N(x,A(x,U))\subseteq U$. Reply to
$(x,U)$ with this cylinder. It is open because $N(y,A)=N(x,A)$ for
$y\in N(x,A)$.

In a legal play let $x_n$ be the marked points and $A_n$ the chosen
coordinate sets. The reply cylinders are nested. Thus for $n\le m$
the point $x_m$ agrees with $x_n$ on $A_n$. In particular all
prescriptions agree on overlaps, so $\bigcup_n(x_n\cap A_n)$ belongs
to every reply, hence to every marked neighbourhood. $\blacksquare$
