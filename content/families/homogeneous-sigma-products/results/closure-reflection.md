---
name: 'Reflecting countably many closures'
status: lean
lean: TopologyByExample.HomogeneousSigma.reflects
order: 14
when: [second-countable]
---
## Statement

Suppose $X$ is second countable. Given countably many subsets $D_j$
of $S(X,I)$ and any countable $C_0\subseteq A$, there is a countable
$E\supseteq C_0$ such that for every $j$
$$
p_E(\overline{D_j})\subseteq
\overline{e_E^{-1}(D_j)}.
$$
Here $p_E$ and $e_E$ are the [restriction and extension maps](sectors.md),
and the closure on the right is taken in $X^E$.

## Proof

*Choosing coordinates.* Given $C_n$, the countable power $X^{C_n}$
is second countable, so each $p_{C_n}(D_j)$ contains a countable
dense subset. Lift its points to $D_j$. Adjoin to $C_n$ the supports
of every chosen lift for all $j$, obtaining $C_{n+1}$. The union
$E=\bigcup_n C_n$ is countable.

*Testing a closure point.* Fix $x\in\overline{D_j}$ and a basic
neighbourhood of $p_E(x)$ in $X^E$. Its finitely many coordinate
restrictions all occur in some $C_n$. They give an open neighbourhood
of $p_{C_n}(x)$ meeting $p_{C_n}(D_j)$ by continuity, so some chosen
lift $y\in D_j$ satisfies those restrictions. Its support lies in
$C_{n+1}\subseteq E$. Thus $e_Ep_E(y)=y$, and $p_E(y)$ belongs to
the original neighbourhood and to $e_E^{-1}(D_j)$. $\blacksquare$
