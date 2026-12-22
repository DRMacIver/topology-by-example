---
value: true
status: lean
lean: TopologyByExample.RationalRows.semiregularSpace
---
We show that each point of an open set $U$ has a regular open neighbourhood contained in $U$.

*Rational points.* Let $q\in U$ be rational. Choose a rational $r>0$ with $r<|q-\ell_0|$ and
$[q-r,q+r]\cap\mathbb Q\subseteq U$. Put $V=(q-r,q+r)\cap\mathbb Q$. The set $\{\infty\}\cup([q-r,q+r]\cap\mathbb Q)$ is
closed in $X$ and so contains $\overline V$. If $\infty$ were interior to $\overline V$, then $[q-r,q+r]$ would contain
almost all points of the row converging to $\ell_0$, and hence $\ell_0$, contrary to the choice of $r$. So
$\operatorname{int}\overline V$ is contained in the interior of $[q-r,q+r]\cap\mathbb Q$ in $\mathbb Q$, which is $V$.

*The endpoint.* Let $\infty\in U$. For each $s_{n,k}\in U$ choose a positive radius $r_{n,k}\le\frac1{k+1}$ such that the
closed interval $I_{n,k}=[s_{n,k}-r_{n,k},s_{n,k}+r_{n,k}]$ lies in $(\frac1{n+2},\frac1{n+1})$ and
$I_{n,k}\cap\mathbb Q\subseteq U$. Let $V$ consist of $\infty$ and the rational points in the interiors of all these
intervals. It is open. Let $T\subseteq\mathbb R$ consist of $0$, all $\ell_n$ and all the intervals $I_{n,k}$. For fixed
$n$ the intervals $I_{n,k}$ converge to $\ell_n$ as $k\to\infty$, so their union with $\{\ell_n\}$ is closed. These unions
converge to $0$ as $n\to\infty$, so $T$ is closed in $\mathbb R$. Hence $E=\{\infty\}\cup(T\cap\mathbb Q)$ is closed in
$X$, and $\overline V\subseteq E$.

The set $W=\operatorname{int}\overline V$ is a regular open neighbourhood of $\infty$ contained in $E$. The points of
$E$ other than $0$ belong to $U$, since the $\ell_n$ are irrational. Every neighbourhood of $0$ contains
$\frac1{m+1}$ for some $m$, and this number does not belong to $T$. So $0\notin W$, and $W\subseteq U$. $\blacksquare$
