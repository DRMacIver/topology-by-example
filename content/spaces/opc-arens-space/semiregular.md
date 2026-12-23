---
value: false
status: lean
lean: TopologyByExample.OpcArensSpace.not_semiregularSpace
---
Let $K\subseteq X$ be compact. We first show that $K$ contains points $x_{m,n}$ for only finitely many $m$. Otherwise
choose one point $x_{m,f(m)}\in K$ for each of infinitely many $m$. The set $E$ of the chosen points has at most one
point in each column and contains no $y_m$, so it is closed in $X$. It is then compact, but it is an infinite set of
isolated points, a contradiction.

Now let $W$ be an open neighbourhood of $\infty$ in $X^*$. Since $X\setminus W$ is compact, there is $N$ with
$x_{m,n}\in W$ for all $m\ge N$ and all $n$. Hence $y_m\in\overline W$ for $m\ge N$, and so $z\in\overline W$. The set
$$\{z\}\cup\{y_m:m\ge N\}\cup\{x_{m,n}:m\ge N,\ n\in\mathbb N\}$$
is open and contained in $\overline W$, so $z\in\operatorname{int}\overline W$.

Thus every regular open set containing $\infty$ contains $z$. The open set $X^*\setminus\{z\}$ contains $\infty$ but
no regular open neighbourhood of it, so the regular open sets do not form a base. $\blacksquare$
