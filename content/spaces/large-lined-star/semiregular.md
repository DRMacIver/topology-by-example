---
value: true
status: lean
lean: TopologyByExample.LinedStar.semiregular
---
## Proof

We show that each $V\in\mathcal B$ is the interior of its closure, so that the regular open sets form a base. Let $x\notin V$ and let $W$ be an open neighbourhood of $x$. It suffices to find an isolated point of $W$ which is not in $V$, because an isolated point of $\overline V$ belongs to $V$. This shows $W\not\subseteq\overline V$.

*Case 1: $x$ is isolated.* Take $x$ itself.

*Case 2: $x$ is $\ell_{a,n}$ or $s_a$.* Then $W$ contains $t_{a,m}$ for all sufficiently large $m$. If $V$ is not one of the sets $U_{a,k}$, it contains at most one of the points $t_{a,m}$. If $V=U_{a,k}$, then $x\notin V$ gives $x=\ell_{a,n}$ with $n<k$, and $t_{a,n}\in W\setminus V$. $\blacksquare$
