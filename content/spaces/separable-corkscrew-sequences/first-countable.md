---
value: true
status: lean
lean: instance
---
The space $Y$ is first countable, and [so is its Jones chain $Z$](../../glossary/jones-chain.md). For each $z\in Z$ let $G_0(z)\supseteq G_1(z)\supseteq\cdots$ be a neighbourhood base of open sets at $z$, with $b\notin G_0(z)$ if $z\ne b$.

Let $x\in X$ and $s=s(x)$. For $m\in\mathbb N$ let $N_m$ be the set of all $y\in X$ with $y_i\in G_m(x_i)$ for all $i\ge s$. The sequence $(G_m(x_i))_i$ is uniform, since $x_i=a$ for almost all $i$. If $y\in N_m$, then $y_i\ne b$ for $i>s$, so $s(y)\le s$. Hence $N_m$ is open.

These sets form a neighbourhood base at $x$. Indeed, let $(O_i)$ be a uniform sequence of open sets with $x_i\in O_i$ for $i\ge s$. There are an index $r\ge s$ and a set $U$ with $x_i=a$ and $O_i=U$ for all $i\ge r$. Choose $m$ with $G_m(a)\subseteq U$ and $G_m(x_i)\subseteq O_i$ for $s\le i<r$. Then $y_i\in O_i$ for all $y\in N_m$ and $i\ge s$. $\blacksquare$
