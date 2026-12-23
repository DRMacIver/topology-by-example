---
value: true
status: lean
lean: TopologyByExample.CellLadders.kMenger
---
Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of $k$-covers. Let $\mathcal V_n=\{\mathbb N^3\setminus U:p\in
U\in\mathcal U_n\}$. Each member of $\mathcal V_n$ meets every [$A_\alpha$](index.md) in a finite set, because $U$ is
open.

For finite $F\subseteq\omega_1$ and $E\subseteq\mathbb N^3$ the set $\{p\}\cup A(F)\cup E$ is compact, since a
neighbourhood of $p$ contains all but finitely many of its points. So it is contained in some $U\in\mathcal U_n$. Then
$\mathbb N^3\setminus U$ is a member of $\mathcal V_n$ disjoint from $A(F)\cup E$. Condition 3 of the
[definition](index.md) gives finite $\mathcal S_n\subseteq\mathcal V_n$. For each member of $\mathcal S_n$ choose a
set $U\in\mathcal U_n$ containing $p$ with that complement.

Let $K$ be compact. By the [description of the compact sets](results/compact-sets.md) there are finite $F$ and $E$
with $K\subseteq\{p\}\cup A(F)\cup E$. Some member of $\bigcup_n\mathcal S_n$ is disjoint from $A(F)\cup E$, so the
corresponding chosen set $U$ contains $K$. Hence the chosen sets together form a $k$-cover. $\blacksquare$
