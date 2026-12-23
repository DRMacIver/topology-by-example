---
value: true
status: lean
lean: instance
---
A singleton $\{x_n\}$, $\{y_n\}$ or $\{z_n\}$ is open and, as the space is [T₁](t1.md), closed, so it is regular open.

Let $U$ be an open set with $a\in U\subseteq A$. Such sets form a neighbourhood base at $a$. Since the points $x_n$,
$y_n$ and $z_n$ are isolated, $\overline U\setminus U\subseteq\{b\}$. Every neighbourhood of $b$ contains some $z_n$,
which is not in $\overline U$, so $b\notin\operatorname{int}\overline U$. Hence $\operatorname{int}\overline U=U$. The
same argument with the points $y_n$ applies to $b$. $\blacksquare$
