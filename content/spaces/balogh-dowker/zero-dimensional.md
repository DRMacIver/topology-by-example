---
value: true
status: lean
lean: instance
---
## Proof

Fix $(a,n)\in U$ with $U$ open. For $0\le j\le n$ write $U_j=\{b:(b,j)\in U\}$. Set $S_n=\{a\}$ and $S_j=d(S_{j+1})\cap U_j$ for $j<n$. The set $V=\bigcup_{j\le n}S_j\times\{j\}$ lies in $U$. If $b\in S_{j+1}$, the filter $\mathcal F_b$ contains both $d(S_{j+1})$ and $U_j$, so $V$ is open. If $b\notin S_{j+1}$, that filter contains the complement of $d(S_{j+1})$. At level $n+1$ the complement of $\{a\}$ belongs to every filter. Thus the complement of $V$ is open as well. $\blacksquare$
