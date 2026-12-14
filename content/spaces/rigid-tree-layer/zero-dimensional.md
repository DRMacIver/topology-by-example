---
value: true
status: lean
lean: TopologyByExample.RigidTreeLayer.zeroDimensional
---
Let $x$ lie in an open set $U$, and let $V$ be the set of words $z$ extending $x$ such that every word between $x$ and $z$, both included, lies in $U$. Then $x \in V \subseteq U$. *$V$ is open:* if $z \in V$, then every child $zd$ with $zd \in U$ lies in $V$, and these letters form a set in $u_z$. *$V$ is closed:* let $z \notin V$. If $z$ extends $x$, some word between $x$ and $z$ is outside $U$, and then no extension of $z$ lies in $V$. If $z$ does not extend $x$, at most one child of $z$ extends $x$, and since $u_z$ is free the other children form a set in $u_z$; none of them lies in $V$. In both cases the complement of $V$ is open at $z$. $\blacksquare$
