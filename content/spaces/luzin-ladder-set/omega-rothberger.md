---
value: true
status: lean
lean: TopologyByExample.LuzinLadders.omegaRothberger
---
Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of $\omega$-covers. For $n\in\mathbb N$ and finite $F\subseteq I$
choose $W(n,F)\in\mathcal U_n$ containing the finite set $\{q_0,\dots,q_n\}\cup F$. The [result on tails of open
sets](results/open-tails.md) gives $k(n,F)\in\mathbb N$ and $b(n,F)\in I$ such that $W(n,F)$ contains every $x\in I$
with $x\ge b(n,F)$ and $r_x\in G(n,k(n,F))$.

Apply condition 5 of the [definition](index.md) with $P_i=\{i\}$ to obtain finite sets $F_n$, and select $W(n,F_n)$
from $\mathcal U_n$. A finite subset of $X$ is contained in $\{q_0,\dots,q_N\}\cup E$ for some $N$ and some finite
$E\subseteq I$. For some $n\ge N$ every point of $E$ either lies in $F_n$ or satisfies $x\ge b(n,F_n)$ and $r_x\in
G(n,k(n,F_n))$. In both cases it lies in $W(n,F_n)$, which also contains $q_0,\dots,q_N$. $\blacksquare$
