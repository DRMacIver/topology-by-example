---
value: true
status: lean
lean: TopologyByExample.LuzinLadders.kRothberger
---
Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of $k$-covers. For $n\in\mathbb N$ and finite $F\subseteq I$ let
$$
K(n,F)=\{q_0,\dots,q_n\}\cup\bigcup_{i\in F}\bigl(\{i,q_{c_i}\}\cup A_i\bigr).
$$
This set is compact, because an open set containing $q_{c_i}$ contains all but finitely many points of
[$A_i$](index.md). Choose $W(n,F)\in\mathcal U_n$ containing $K(n,F)$. The [result on tails of open
sets](results/open-tails.md) gives $k(n,F)\in\mathbb N$ and $b(n,F)\in I$ such that $W(n,F)$ contains every $x\in I$
with $x\ge b(n,F)$ and $r_x\in G(n,k(n,F))$.

Apply condition 5 of the [definition](index.md) with $P_i=\{i\}\cup A_i$ to obtain finite sets $F_n$. From $\mathcal
U_n$ select $W(n,F_n)$.

Let $K$ be compact. By the [description of the compact sets](results/compact-sets.md) there are $N\in\mathbb N$ and a
finite $E\subseteq I$ with $K\subseteq\{q_0,\dots,q_N\}\cup\bigcup_{i\in E}P_i$. Some $n\ge N$ satisfies
$$
\bigcup_{i\in E}P_i\subseteq\bigcup_{i\in F_n}P_i\cup\{x\in I:x\ge b(n,F_n),\ r_x\in G(n,k(n,F_n))\}.
$$
The right side is contained in $W(n,F_n)$, and so are $q_0,\dots,q_N$. Hence $K\subseteq W(n,F_n)$. $\blacksquare$
