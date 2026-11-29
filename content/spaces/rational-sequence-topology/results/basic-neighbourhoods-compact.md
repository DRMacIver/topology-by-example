---
name: Basic neighbourhoods are compact
status: lean
lean: TopologyByExample.RationalSequence.isCompact_basicNhd
order: 2
---
## Statement

Every basic neighbourhood $B(x, n)$ is compact.

## Proof

For a rational $x$ the set $B(x, n) = \{x\}$ is a single point. For an irrational
$x$, let $\mathcal{U}$ be an open cover of $B(x, n)$. Some $U_0 \in \mathcal{U}$
contains $x$, and it contains $s_x(k)$ for all $k \ge m$, for some $m$. Each of
the finitely many points $s_x(k)$ with $n \le k < m$ lies in some member of
$\mathcal{U}$, and these members together with $U_0$ cover $B(x, n)$.
$\blacksquare$
