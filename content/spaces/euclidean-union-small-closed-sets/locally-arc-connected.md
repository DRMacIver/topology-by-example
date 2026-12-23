---
value: true
status: lean
lean: instance
---
We show that any two different points $x,y$ of an open set $W\subseteq X$ are joined by an arc in $W$. There is an $m$ with $x,y\in R_m$ and $X\setminus W\subseteq R_m$. Let $e_m\in X$ be the sequence whose term with index $m$ is $1$ and whose other terms are $0$. Put
$$
\gamma(t)=(1-t)x+ty+t(1-t)e_m,\qquad t\in[0,1].
$$
Then $\gamma(0)=x$ and $\gamma(1)=y$. For $0<t<1$ the coordinate of $\gamma(t)$ with index $m$ is not $0$, so $\gamma(t)\notin R_m$ and $\gamma(t)\in W$.

The map $\gamma$ is injective, since $x\ne y$ differ in a coordinate with index less than $m$. It is a continuous map into the Euclidean space $R_{m+1}$. A closed set $C\ne X$ meets $R_{m+1}$ in a closed subset of $R_{m+1}$, so $\gamma^{-1}(C)$ is closed. If $F\subseteq[0,1]$ is closed, then $\gamma(F)$ is a compact subset of $R_{m+1}$, and hence closed in $X$. So $\gamma$ is a homeomorphism onto its image. $\blacksquare$
