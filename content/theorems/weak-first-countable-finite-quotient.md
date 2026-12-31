---
name: Finite-to-one quotient maps preserve weak first countability
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.WeakLimits.of_finite_fibres
---
## Statement

If $q\colon X\to Y$ is a quotient map with finite fibres and $X$ is
[weakly first countable](../properties/weakly-first-countable.md), then
$Y$ is weakly first countable.

## Proof

Choose a decreasing weak base $B(x,n)$ in $X$. Put
$$
C(y,n)=\bigcup_{q(x)=y} q[B(x,n)].
$$
These sets contain $y$ and decrease with $n$. For an open neighbourhood
$U$ of $y$ each $x\in q^{-1}(y)$ has some $n_x$ such that
$B(x,n_x)\subseteq q^{-1}(U)$. At the maximum of these finitely many
indices we have $C(y,n)\subseteq U$.

Conversely, suppose $U\subseteq Y$ contains some $C(y,n)$ for each of its
points $y$. For $x\in q^{-1}(U)$ the choice at $y=q(x)$ gives
$B(x,n)\subseteq q^{-1}(U)$. Thus $q^{-1}(U)$ is open by the weak base
test, so $U$ is open by the quotient property. $\blacksquare$
