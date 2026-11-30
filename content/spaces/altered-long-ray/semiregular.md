---
value: false
status: lean
lean: TopologyByExample.AlteredLongRay.not_semiregularSpace
---
A set is *regular open* if it is the interior of its closure. We show that no regular open set $W$
satisfies $\infty \in W \subseteq U_0$, so the regular open sets do not form a base.

Suppose $W$ is one. It is open, so it contains some $U_\gamma$. Let $O$ be the open interval of $L$
from $(\gamma, \tfrac12)$ to $(\gamma + 1, \tfrac12)$; it is open in $X$. Every point of $O$ lies in
the closure of $U_\gamma$. A point $(\delta, s)$ of $O$ with $s > 0$ has $\delta \ge \gamma$, so it lies
in $U_\gamma$. The only point of $O$ with $s = 0$ is $(\gamma + 1, 0)$. It is the least upper bound in
$L$ of the points $(\gamma, t)$, $0 < t < 1$, which lie in $U_\gamma$, so it lies in their closure in
$L$, and so in the closure of $U_\gamma$ in $X$. Hence $O$ is an open subset of $\overline{U_\gamma}
\subseteq \overline{W}$, and so $O \subseteq \operatorname{int} \overline{W} = W \subseteq U_0$. But
$(\gamma + 1, 0) \in O$ does not lie in $U_0$. $\blacksquare$

Since [regular spaces are semiregular](../../theorems/regular-implies-semiregular.md), the altered
long ray is not regular.
