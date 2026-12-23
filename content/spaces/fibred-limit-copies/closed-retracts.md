---
value: false
status: lean
lean: TopologyByExample.FibredLimitCopies.not_closedRetracts
---
Let $L=L_0\times\{0\}$ and $q=(t_0,0)$. Define $f\colon X\to L\cup\{q\}$ by $f(x)=x$ for $x\in L$ and $f(x)=q$ for
$x\notin L$. We show that $f$ is continuous. Let $U\subseteq X$ be open. If $q\notin U$, then $f^{-1}(U)=L\cap U$ consists
of isolated points. If $q\in U$, then $f^{-1}(U)=X\setminus(L\setminus U)$. The set $L\setminus U$ is finite, and points
of $X$ are [closed](t1.md). So $f^{-1}(U)$ is open.

Hence $L\cup\{q\}$ is a retract of $X$. It is [not closed](kc-space.md). $\blacksquare$
