---
value: true
status: lean
lean: TopologyByExample.SmallPropertySetWitnesses.omegaToOmega_sum_naturals_hfpp
---
A homeomorphism preserves the iterated derived sets. We show that $\omega^\omega$ is the only point that belongs to
the $n$-th derived set for every $n$, so that every homeomorphism fixes it.

By induction on $n$, every nonzero point of the $n$-th derived set of $[0, \omega^\omega]$ has the form $\omega^n \cdot \kappa$ with
$\kappa > 0$, and for $n \ge 1$ the point $0$, which is isolated, is not in it. This is trivial for $n = 0$. Let $x = \omega^n \cdot \kappa$
be in the $(n+1)$-st derived set. If $\kappa = \lambda + 1$, then no point of the form $\omega^n \cdot \mu$ lies strictly between
$\omega^n \cdot \lambda$ and $x$, so $x$ is not a limit of other points of the $n$-th derived set. Hence $\kappa$ is a limit ordinal,
$\kappa = \omega \cdot \mu$ with $\mu > 0$, and $x = \omega^{n+1} \cdot \mu$. In particular every point of the $n$-th derived set
with $n \ge 1$ is at least $\omega^n$.

The points of $\mathbb N$ are isolated, so they are not in the
first derived set of $[0, \omega^\omega] \sqcup \mathbb N$. A point $x < \omega^\omega$ satisfies $x < \omega^n$ for some
$n \ge 1$, so it is not in the $n$-th derived set. For every $k$ the point
$\omega^k$ [belongs to the $k$-th derived set](../omega-to-omega-plus-one/finite-cantor-bendixson-rank.md). These sets are closed and
decreasing, and $\omega^\omega$ is the limit of the points $\omega^k$, so $\omega^\omega$ belongs to all of them. $\blacksquare$
