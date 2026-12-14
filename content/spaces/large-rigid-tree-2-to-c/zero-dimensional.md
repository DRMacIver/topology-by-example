---
value: true
status: lean
lean: instance
---
## Proof

Let $U$ be an open set containing $x$, and let $V$ be the set of lists $z$ extending $x$ such that every list between $x$ and $z$, both included, lies in $U$. Then $x \in V \subseteq U$. The set $V$ is open: if $z \in V$, then $u_z$-almost all children of $z$ lie in $U$, and these lie in $V$. Its complement is open: let $z \notin V$. A child $d :: z$ in $V$ must be $x$ itself, since otherwise $z$ would lie in $V$; and $u_z$-almost every letter $d$ has third coordinate larger than that of the most recent letter of $x$, so $d :: z \ne x$. So $u_z$-almost all children of $z$ lie outside $V$. Hence the clopen sets form a base. $\blacksquare$
