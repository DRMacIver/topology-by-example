---
value: true
status: lean
lean: inferInstance
---
*The answers.* The second player answers a point $x$ in an open set $U$ as follows. If $x=p$ or $x=(\infty,n)$, the answer
is $U$ for $p$ and $U\cap(K\times\{n\})$ for $(\infty,n)$. If $x=(y,n)$ with $y\in Y$, the answer is $D\times\{n\}$, where
$y\in D$ and $D\times\{n\}\subseteq U$, and $D$ is the set $V(t,\beta)$ for a node $y=t$, the set $V(t,\beta,\lambda)$ for a
stop $y=s(t,\lambda)$ with $\lambda>0$, and $\{y\}$ in the remaining cases. We write $U_0\supseteq U_1\supseteq\cdots$ for
the open sets played by the first player and $x_i\in U_i$ for the marked points. We show that $\bigcap_iU_i\ne\varnothing$.

*Simple cases.* If the sequence $(x_i)$ is eventually constant, its final value belongs to every $U_i$. This holds in
particular if all $x_i$ are equal to $p$. Otherwise, from some index on, all $x_i$ lie in one copy $K\times\{n\}$. If they
are then always equal to $(\infty,n)$, the sequence is eventually constant. So we may assume that
$x_i=(y_i,n)$ with $y_i\in Y$ for all $i\ge k$. Assume also that $(y_i)$ is not eventually constant. Then no $y_i$ is an
infinite sequence, as the answer would be a single point. So $y_i$ is a node $t_i$ or a stop over a node $t_i$. The answer
$D_i$ is contained in $[t_i]$, so $t_i$ is an initial segment of $t_j$ for $k\le i\le j$.

*The nodes grow.* We show that the lengths of the $t_i$ are unbounded. Otherwise $t_i=t$ for all large $i$. If $y_i$ is the
stop $s(t,\lambda)$, then the answer contains no node $t$ and only stops $s(t,\mu)$ with $\mu\le\lambda$. So after the first
stop only stops with nonincreasing indices occur. These indices are eventually constant, and so is $(y_i)$, a
contradiction.

*A common point.* Let $c$ be the infinite sequence having all the $t_i$ as initial segments. Let $i\ge k$ and let $j\ge i$ be
the last index with $t_j=t_i$. Then $y_{j+1}\in D_j\cap[t_i\alpha]$ for some $\alpha$. By the form of the answers
$[t_i\alpha]\subseteq D_j$. The node $t_{j+1}$ has $t_i\alpha$ as an initial segment, so $c\in[t_i\alpha]$. Hence
$(c,n)\in D_j\times\{n\}\subseteq U_j\subseteq U_i$. So $(c,n)\in\bigcap_iU_i$. $\blacksquare$
