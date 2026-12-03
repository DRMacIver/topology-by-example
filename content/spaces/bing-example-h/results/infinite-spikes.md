---
name: Infinitely many assigned spikes have a common point
status: lean
lean: TopologyByExample.BingExampleH.infinite_spikes
---
## Statement

For every choice of finite sets $F_p \subseteq Q$ and heights $n_p \in \mathbb{N}$ indexed by $p \in \mathbb{R}$, some point of $X$ belongs to infinitely many of the spikes $N(p, F_p, n_p)$.

## Proof

Since $\mathbb{R}$ is uncountable and $\mathbb{N} \times \mathbb{N}$ is countable, there exist $n, k \in \mathbb{N}$ and an infinite subset $J \subseteq \mathbb{R}$ such that $n_p = n$ and $|F_p| = k$ for every $p \in J$.

For each $p \in J$, the values $x_p(q) \in \{0, 1\}$ for $q \in F_p$ form a finite binary prescription of size $k$ on $Q$. By the theorem on [bounded finite binary specifications](../../../theorems/infinite-compatible-binary-specifications.md), there is a function $g : Q \to \{0, 1\}$ that agrees with $x_p$ on $F_p$ for infinitely many $p \in J$.

Define $y \in X$ by $y(q) = 2(n + 2) + g(q)$ for every $q \in Q$. Then $y(q) \ge 2(n + 2) > n + 1$ for all $q \in Q$, and $y(q) \equiv g(q) \pmod{2}$, so $y \in N(p, F_p, n_p)$ for every $p \in J$ at which $g$ agrees with $x_p$ on $F_p$. Thus $y$ lies in infinitely many of the assigned spikes. $\blacksquare$
