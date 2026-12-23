---
name: Countable deletions and the Rothberger property
kind: general
concerns:
  properties: [rothberger, second-countable]
status: lean
lean: TopologyByExample.CountableDeletion.rothberger
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md) space. Let $X'$ be the same set with the topology whose basis
consists of the sets $V\setminus A$, where $V$ is open in $X$ and $A$ is countable. If $X$ is
[Rothberger](../properties/rothberger.md), then so is $X'$.

## Proof

For $U$ open in $X'$ there is an open $V(U)\supseteq U$ of $X$ such that $V(U)\setminus U$ is countable. Indeed, let $V(U)$ be the
union of all open $V$ of $X$ with $V\setminus U$ countable. By second countability countably many of these $V$ have the same union.

Let $\mathcal U_0,\mathcal U_1,\dots$ be open covers of $X'$. The sets $V(U)$ with $U\in\mathcal U_{2n}$ form an open cover of $X$. So there are
$U_{2n}\in\mathcal U_{2n}$ such that the sets $V(U_{2n})$ cover $X$. Then $\bigcup_nU_{2n}$ contains all points outside the countable set
$\bigcup_n(V(U_{2n})\setminus U_{2n})$. Use the covers $\mathcal U_{2n+1}$ to cover the points of this set one at a time,
with repetitions if necessary. If there are no such points, choose arbitrary members. $\blacksquare$
