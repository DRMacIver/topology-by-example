---
value: true
status: lean
lean: inferInstance
---
Let $U\subseteq X$ be nonempty and open, and suppose that $U$ lies in a compact set. Every compact set is contained in
$C\cup\{z_{n,m}:n<N\}$ for some $N$, by the [description of the compact sets](results/compact-sets.md). So $z_{n,m}\in
U$ implies $n<N$.

The set $U\cap C$ is nonempty, since $z_{n,m}\in U$ implies that $U$ meets $F_{n,m}$. As $C$ has no isolated points,
$U\cap C\setminus\{d_n:n<N\}$ is a nonempty open subset of $C$. It contains some $d_n$, and here $n\ge N$. But then
$z_{n,m}\in U$ for some $m$. This is a contradiction. $\blacksquare$
