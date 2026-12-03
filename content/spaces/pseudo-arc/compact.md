---
value: true
status: lean
lean: instance
---
Because each chain $C_{n+1}$ closure-refines $C_n$ and has only finitely many
links, we have
$$
\bigcup C_{n+1} \subseteq \overline{\bigcup C_{n+1}}
= \bigcup_{L \in C_{n+1}} \overline{L} \subseteq \bigcup C_n
$$
for every $n \in \mathbb{N}$. Hence
$P = \bigcap_{n=0}^{\infty} \bigcup C_n = \bigcap_{n=0}^{\infty} \overline{\bigcup C_n}$,
so $P$ is closed in $\mathbb{R}^2$. Moreover, $P$ is contained in the bounded
union $\bigcup C_0 = (-3/4, 7/4) \times (-1, 1)$, so $P$ is closed and bounded
in $\mathbb{R}^2$ and therefore compact. $\blacksquare$
