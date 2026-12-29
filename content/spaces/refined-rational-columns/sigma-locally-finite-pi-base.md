---
value: false
status: lean
lean: TopologyByExample.RefinedRationalColumns.not_sigmaLocallyFinitePiBase
---
Only finitely many columns can contain a member of a locally finite
family of nonempty open sets. Otherwise choose distinct such columns
$C_{a(n)}$, $n\in\mathbb N$, and a family member $V_n\subseteq C_{a(n)}$
for each $n$.

At the corresponding apex $p_a$, every basic neighbourhood $U(a,S)$
meets $V_n$ for each $n\in S$. Indeed, $V_n$ is
[infinite](has-isolated-point.md), while $U(a,S)$ misses only finitely
many points of $C_{a(n)}$. Since every $S\in\mathcal F$ is infinite
and the $V_n$ are distinct, this contradicts local finiteness.

Countably many locally finite families can therefore supply members
inside only countably many columns. A $\pi$-base must supply a member
inside every one of the uncountably many open columns. $\blacksquare$
