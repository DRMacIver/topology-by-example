---
value: true
status: lean
lean: inferInstance
---
Let $C\subseteq X$ be compact. Each set $C_n=\{x\in K:(x,n)\in C\}$ is compact, because $K\times\{n\}$ is closed in $X$. So
$C_n$ is closed, as $K$ [is KC](results/compact-space.md). If $p\in C$, it follows that $C$ is closed.

Let $p\notin C$. The open sets $K\times\{0,\dots,m\}$ cover $C$ and increase with $m$. So $C_n$ is empty for all large $n$,
and the complement of $C$ is open. $\blacksquare$
