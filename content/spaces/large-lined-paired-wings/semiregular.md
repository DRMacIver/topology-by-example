---
value: true
status: lean
lean: TopologyByExample.LinedWings.semiregular
---
## Proof

We show that each $V\in\mathcal B$ is the interior of its closure, so that the regular open sets form a base. Let $x\notin V$ and let $W$ be an open neighbourhood of $x$. It suffices to find an isolated point of $W$ which is not in $V$, because an isolated point of $\overline V$ belongs to $V$. This shows $W\not\subseteq\overline V$.

*Case 1: $x$ is isolated.* Take $x$ itself.

*Case 2: $x=h$.* Then $W$ contains all points $a_i$. Since $h\notin V$, the set $V$ is not $N(h)$ or a set $U_{a,n}$, so it contains at most one of the points $a_i$.

*Case 3: $x$ is $e_i$, $x_i$ or $y_i$.* Then $W$ contains the isolated points of $N(x)$. The only member of $\mathcal B$ containing $a_i$, $b_i$ and $c_i$ is $N(e_i)$. The members containing $a_i$ and $b_i$ are $N(x_i)$, $N(e_i)$ and the sets $U_{0,n}$, all of which contain $x_i$. The members containing $a_i$ and $c_i$ are $N(y_i)$, $N(e_i)$ and the sets $U_{1,n}$, all of which contain $y_i$. Since $x\notin V$, some isolated point of $N(x)$ is not in $V$.

*Case 4: $x$ is $\ell_{a,n}$ or $s_a$.* Then $W$ contains $t_{a,m}$ for all sufficiently large $m$. If $V$ is not one of the sets $U_{a,k}$, it contains at most one of the points $t_{a,m}$. If $V=U_{a,k}$, then $x\notin V$ gives $x=\ell_{a,n}$ with $n<k$, and $t_{a,n}\in W\setminus V$. $\blacksquare$
