---
name: Simultaneous limits outside a weak basic set
kind: general
concerns:
  properties: [weakly-first-countable, t1]
status: lean
lean: TopologyByExample.WeakLimits.many_limits
---
## Statement

Let $B_n(x)$ be a decreasing [weak base](../properties/weakly-first-countable.md)
at each point of a [$T_1$](../properties/t1.md) space. Suppose every
neighbourhood of $x$ contains all but finitely many points of $S$, yet
$S\setminus B_k(x)$ is infinite. For every natural number $m$ there
is an infinite subset of this difference converging in the same sense
to $m$ distinct points other than $x$.

## Proof

Start with $T=S\setminus B_k(x)$ and no additional limits. Suppose
$T$ has been thinned to an infinite set converging to all points of
a finite set $F$ disjoint from $\{x\}$. It still converges to $x$, so
$X\setminus(T\cup F)$ contains $x$ but is not open. Choose $y$ there
such that every $B_n(y)$ meets $T\cup F$. Some $B_j(y)$ misses $F$
because $F$ is closed. By decreasingness every $B_n(y)$ must then
meet $T$, so $y\ne x$.

Choose $t_n\in B_n(y)\cap T$. These points converge to $y$ since
every neighbourhood of $y$ contains some $B_n(y)$. Their range is
infinite, since otherwise it would be closed and contain $y$.
Replace $T$ by this range. All the old limits persist and $y$ gives
one more, proving the claim by induction. $\blacksquare$
