---
value: true
status: lean
lean: TopologyByExample.SmallDenseCube.anticompactSpace
---
For each $f\in D$ choose a pair $(F_f,n_f)$ such that $f$ is [twisted](index.md) over it. Let $E_f=F_f\times\{0,\ldots,n_f\}$, so that $f$ depends only on the values of its argument on $E_f$.

Let $K\subseteq D$ be infinite. For a finite set $E\subseteq\mathbb R\times\mathbb N$ there are only finitely many $f\in D$ with $F_f\times\{n_f\}\subseteq E$, since all these $f$ depend only on the values on a fixed finite set. So we can choose $g_0,g_1,\ldots\in K$ and pairs $q_k=(x_k,n_{g_k})$ with $x_k\in F_{g_k}$ and $q_k\notin E_{g_i}$ for all $i<k$. Since $q_i\in E_{g_i}$, the pairs $q_k$ are distinct.

Let $h\in D$. We show that $h$ is not a cluster point of the sequence $(g_k)$. There is $m$ with $q_k\notin E_h$ for all $k\ge m$. Let $c$ be the value of $h$ at the function with all values $0$. For $k\in\mathbb N$ let $C_k$ be the set of the $s\in C$ with $h(s)=c$ and $g_i(s)\ne c$ for $m\le i<k$. It is closed in the compact product topology of $C$.

No $C_k$ is empty. This is true for $k=0$. Let $s\in C_k$. If $k<m$ or $g_k(s)\ne c$, then $s\in C_{k+1}$. Otherwise change $s$ at $q_k$. This changes the value of $g_k$ and changes neither the value of $h$ nor that of $g_i$ for $i<k$. So the new function lies in $C_{k+1}$.

By compactness there is $s\in\bigcap_kC_k$. It satisfies $g_k(s)\ne h(s)$ for all $k\ge m$, so $h$ is not a cluster point. Hence the sequence $(g_k)$ in $K$ has no cluster point, and $K$ is not compact. $\blacksquare$
