---
value: true
status: lean
lean: TopologyByExample.SatV2.shrinkingSpace_omegaOne
---
The space is normal, so by the usual splitting of a closed shrinking into an open one it is enough to find, for each
open cover $\mathcal U$, closed sets $F_U\subseteq U$ that cover. Choose $f(\alpha)\in\mathcal U$ containing $\alpha$ for
every $\alpha<\omega_1$ and, for each limit ordinal $\lambda$, some $g(\lambda)<\lambda$ with
$(g(\lambda),\lambda]\subseteq f(\lambda)$.

*Some value $c$ of $g$ is taken at cofinally many limits.* Otherwise, for every $c$ choose a bound $b(c)$ above all limits
with $g=c$. Define $s(y)>y$ above $b(c)$ for all $c\le y$; this is possible as only countably many $c$ are involved and
countable sets are bounded. Starting from $0$ and iterating $s$ gives an increasing sequence with limit $\lambda$, a
limit ordinal. Then $g(\lambda)<\lambda$ lies below some term $a_n$ of the sequence, so $b(g(\lambda))<a_{n+1}\le\lambda$,
but $\lambda$ is a limit with $g(\lambda)=g(\lambda)$, so $\lambda\le b(g(\lambda))$, a contradiction.

Let $S$ be the cofinal set of limits $\lambda$ with $g(\lambda)=c$; so $(c,\lambda]\subseteq f(\lambda)$ for $\lambda\in S$.

*The initial segment.* $[0,c]$ is compact and open, so finitely many members of $\mathcal U$ cover it, and the finite
shrinking lemma gives closed sets inside these members covering $[0,c]$.

*Above $c$.* If for some $U_0\in\mathcal U$ the set $\{\lambda\in S:f(\lambda)=U_0\}$ is unbounded, then $(c,\omega_1)\subseteq U_0$,
because each such $\lambda$ gives $(c,\lambda]\subseteq U_0$. The set $(c,\omega_1)$ is closed, as the complement of the open set $[0,c]$, and
we take it as the piece belonging to $U_0$ (and the empty set for the other members). Otherwise each fibre
$\{\lambda\in S:f(\lambda)=U\}$ is bounded. Let $A$ be the set of $\lambda\in S$ such that no smaller $\lambda'\in S$ has
$f(\lambda')=f(\lambda)$. Then $A$ is cofinal in $\omega_1$. Indeed, suppose $A$ is bounded by $b_0$. The countably many
members $f(\alpha)$, $\alpha\le b_0$, have bounded fibres, so all are bounded by some $b'$. Choose $\lambda\in S$ above $b_0$
and $b'$. The least member $\lambda_0$ of the fibre of $f(\lambda)$ lies in $A$, so $\lambda_0\le b_0$, and then $\lambda$ lies in the
fibre of $f(\lambda_0)$, so $\lambda\le b'$, a contradiction. The map $f$ is injective on $A$. For each $U$ in the image of
$f|_A$ take the $\lambda_U\in A$ with $f(\lambda_U)=U$ and put $F'_U=(c,\lambda_U]$, which is closed (it is the intersection of the
closed sets $(c,\omega_1)$ and $[0,\lambda_U]$) and contained in $U$ because $\lambda_U\in S$; for the other members put $F'_U=\varnothing$.
Every $\xi>c$ lies in $(c,\lambda]$ for some $\lambda\in A$, since $A$ is cofinal, and then in $F'_{f(\lambda)}$.

Taking for each $U$ the union of its closed piece in $[0,c]$ and its piece above $c$ gives closed sets $F_U\subseteq U$ that cover the space,
and normality turns them into an open shrinking with closures inside the members. $\blacksquare$
