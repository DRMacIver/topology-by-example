---
value: false
status: lean
lean: TopologyByExample.WindowCone.Concrete.not_countablyParacompactSpace
---
For $n\in\mathbb N$ let $F_n$ be the set of all points of $X$ outside $W\times(0,1]$ whose height is at least $1-\frac1{n+1}$. The set $W\times(0,1]$ is open in $X$ and the height $h$ is continuous, so $F_n$ is closed. The sets $F_n$ decrease. Their intersection is empty, because all points of $X$ outside $W\times(0,1]$ have height less than $1$. Suppose that $X$ is countably paracompact. By the [closed-sequence criterion](../../theorems/countably-paracompact-closed-sequence-criterion.md) there are open sets $G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\emptyset$.

Choose a point $x_\alpha\in W_\alpha$ for each $\alpha<\omega_1$. The point $(x_\alpha,1)$ of $X$ is not in $\overline{G_n}$ for some $n$. So there are $n,k\in\mathbb N$ such that $(x_\alpha,t)\notin G_n$ for all $t\in(0,1]$ with $t>1-\frac1{k+1}$. There are uncountably many $\alpha$ and only countably many pairs $(n,k)$. So one pair $(n,k)$ has this property for all $\alpha$ in an infinite set $S$.

The points $x_\alpha$ with $\alpha\in S$ are distinct, and $L$ is compact. So they have an accumulation point $y\in L$. Each open set $W_\alpha$ contains only one of the chosen points, so $y\notin W$. Choose $t<1$ with $t>1-\frac1{n+1}$ and $t>1-\frac1{k+1}$. Then $(y,t)\in F_n\subseteq G_n$. Since $G_n$ is open, there is $\alpha\in S$ with $(x_\alpha,t)\in G_n$. This contradicts the choice of $(n,k)$. $\blacksquare$
