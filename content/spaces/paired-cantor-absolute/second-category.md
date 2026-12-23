---
value: true
status: lean
lean: TopologyByExample.PairedCantorAbsolute.not_isMeagre_univ
---
Let $N_0,N_1,\dots$ be nowhere dense subsets of $X$. We choose nonempty open sets $V_0,V_1,\dots$ in $Z$ with $V_0=Z$ such that $\overline{V_{n+1}}\subseteq V_n$ and $V_{n+1}^*\cap N_n=\emptyset$. Let $V_n$ be given. The nonempty open set $V_n^*$ is not contained in the closure of $N_n$. So there are a point $x\in V_n^*$ and an open $U\subseteq Z$ with $x\in U^*$ and $U^*\cap N_n=\emptyset$. Let $V_{n+1}$ be a nonempty open set whose closure is contained in $U\cap V_n$.

For each $n$ choose $a_n\in V_n$ with $\sigma(a_n)\in V_n$. There are a free ultrafilter $u$ and a point $z$ such that $a_n\to z$ and $\sigma(a_n)\to\sigma(z)$ along $u$. For $m>n$ the points $a_m$ and $\sigma(a_m)$ are in $V_{n+1}$. Therefore $z$ and $\sigma(z)$ are in $\overline{V_{n+1}}\subseteq V_n$ for all $n$. So the point $\{z,\sigma(z)\}$ is in $V_{n+1}^*$ for all $n$, and it is in no $N_n$. $\blacksquare$
