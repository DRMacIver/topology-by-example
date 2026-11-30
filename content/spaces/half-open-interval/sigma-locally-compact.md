---
value: true
status: lean
lean: TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
---
We show that $J$ is σ-compact and weakly locally compact. For $0 \le b < 1$ the
interval $[0, b]$ is a compact subset of $\mathbb{R}$, by the Heine–Borel
theorem, contained in $J$, so it is a compact subset of $J$.

*σ-compact.* Every $t \in J$ satisfies $t \le 1 - 1/n$ for some integer
$n \ge 1$, so $J = \bigcup_{n \ge 1} [0, 1 - 1/n]$, a countable union of compact
sets.

*Weakly locally compact.* Let $t \in J$ and $b = (1 + t)/2$, so $t < b < 1$. The
set $[0, b) = J \cap (-1, b)$ is open in $J$ and contains $t$, so the compact
set $[0, b]$ is a neighbourhood of $t$ in $J$. $\blacksquare$
