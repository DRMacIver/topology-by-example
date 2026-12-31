---
name: 'Countable $cs^*$-character for quotients with finite limit sets'
kind: general
concerns:
  properties: [weakly-first-countable, t1]
status: lean
lean: TopologyByExample.WeakLimits.FiniteLimits.csStar
---
## Statement

Let $q:X\to Y$ be a countable-to-one quotient map from a
[weakly first countable](../properties/weakly-first-countable.md) space to a
[$T_1$ space](../properties/t1.md) in which every infinite set converges
to only finitely many points. Then $Y$ has
[countable $cs^*$-character](alpha-4-countable-cs-star.md).

## Proof

Use a decreasing weak base $B_n(i)$ on $X$. The sets $D_n(i)=q[B_n(i)]$
satisfy the [indexed open set test](weak-indexed-finite-limits.md),
since openness is detected by inverse image. At $y\in Y$ take all the
$D_n(i)$ with $q(i)=y$. There are countably many of these.

Suppose $S$ is infinite and converges to $y$. The test gives $i$ over $y$
such that every $D_n(i)$ meets $S\setminus\{y\}$. Each intersection
is infinite, since a later set would miss a finite intersection by $T_1$.
For any open neighbourhood of $y$, some $D_n(i)$ lies in it. $\blacksquare$
