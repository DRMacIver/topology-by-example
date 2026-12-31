---
name: 'Closures of neighbourhoods of the centres'
kind: general
concerns:
  properties: [almost-hereditarily-lindelof, locally-countable, locally-one-euclidean]
status: lean
lean: TopologyByExample.HalfLineBridges.countable_of_almost
---
## Statement

In the [two-circle construction](two-circle-real-charts.md), suppose
each centre has a neighbourhood in $X$ with countable closure in $X$.
If the resulting space $Y$ is
[almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md),
then $X$ is countable.

## Proof

For $U\subseteq X$ let $E(U)$ consist of the points of $U$ together
with all points assigned to those centres in the construction.
The sets $E(U)$ and $E(V)$ are disjoint whenever $U$ and $V$ are.
If $U$ is a neighbourhood of $x$ in $X$, then $E(U)$ is a neighbourhood
of $x$ in $Y$. Indeed, choose $K(x,n)\subseteq U$. The curve for
$K(x,n)$ stays in $E(U)$ and has $x$ at its midpoint.

Consequently $\overline{E(U)}^{\,Y}\cap X\subseteq\overline U^{\,X}$.
Every point outside $\overline U^{\,X}$ in $X$ has the neighbourhood
$E(X\setminus U)$ disjoint from $E(U)$.

For each $x\in X$ take a neighbourhood $U_x$ with countable closure
in $X$. The open sets $\operatorname{int}_Y E(U_x)$ cover $X$.
If $Y$ is almost hereditarily Lindelöf, the closures of countably
many of these sets cover $X$. Each of those closures meets $X$ in
a countable set, so $X$ is countable. $\blacksquare$
