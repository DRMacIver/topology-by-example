---
value: true
status: lean
lean: inferInstance
---
Let $E$ be the set of isolated points, that is, of all points that are not nodes.

*A criterion.* Let $x\in U$ with $U$ open. Suppose that there is an open $M$ with $x\in M\subseteq U$ such that every point
outside $U$ lies in $\overline{E\setminus M}$. Then $G=\operatorname{int}\overline M$ is a regular open neighbourhood of
$x$. If some $y\in G$ were outside $U$, then $G$ would contain a point of $E\setminus M$. This point is isolated and
belongs to $\overline M$, hence to $M$, a contradiction. So $G\subseteq U$. It remains to find such an $M$. Isolated points
outside $U$ belong to $E\setminus M$ for every $M\subseteq U$, so only the nodes outside $U$ matter.

*Leaves converging to a node.* Let $s$ be a node. The uncountable set $\omega_1$ is not small for $s$, so there are
$\alpha_n$ such that $r(\alpha_n)$ converges to a point of $P_s$. If $V$ is a neighbourhood of $s$, then
$[s\alpha_n]\subseteq V$ for all large $n$. So the leaves at $s\alpha_n$ converge to $s$.

*Isolated points.* If $x$ is isolated let $M=\{x\}$. For a node $s\notin U$ the leaves at $s\alpha_n$ converge to $s$, and
almost all of them differ from $x$. So $s\in\overline{E\setminus M}$.

*Nodes.* Let $x=t$ be a node. Let $M$ consist of $t$, of all sets $[t\alpha]\subseteq U$, and of all shared points of $U$.
Then $M\subseteq U$. The set $M$ is open, since for a node $s\in M$ with $s\ne t$ all sets $[s\alpha]$ are contained in $M$.
Let $s\notin U$ be a node. We show that no leaf at a node $s\alpha$ belongs to $M$, which gives
$s\in\overline{E\setminus M}$. Otherwise this leaf lies in some $[t\beta]\subseteq U$, so $t\beta$ is an initial segment of
$s\alpha$. If $t\beta=s\alpha$, then $s=t\in U$. If not, then $t\beta$ is an initial segment of $s$ and
$s\in[t\beta]\subseteq U$. Both are impossible. $\blacksquare$
