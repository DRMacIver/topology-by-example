---
name: Locally compact
status: lean
lean: TopologyByExample.RationalSequence.instLocallyCompactSpace
order: 2
---
## Statement

Every neighbourhood of a point $x$ contains a compact neighbourhood of $x$.

## Proof

The sets $B(x, n)$, $n \in \mathbb{N}$, form a neighbourhood base at $x$ (see the
definition), so it suffices to show that each is compact. For a rational $x$ it is a single
point. For an irrational $x$, let $\mathcal{U}$ be an open cover of $B(x, n)$. Some $U_0 \in \mathcal{U}$ contains
$x$, and it contains $s_x(k)$ for all $k \ge m$, for some $m$. Each of the
finitely many points $s_x(k)$ with $n \le k < m$ lies in some member of
$\mathcal{U}$, and these members together with $U_0$ cover $B(x, n)$.
$\blacksquare$
