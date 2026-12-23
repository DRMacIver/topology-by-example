---
value: true
status: lean
lean: TopologyByExample.PerfectSetLayers.closedRetracts
---
Let $r\colon X\to X$ be a retraction onto $A$. If $p\in\overline A\setminus A$, then $p$ and $r(p)$ have no disjoint neighbourhoods $U$ and $V$, because
$U\cap r^{-1}(V)$ would contain a point $z\in A$, and $z=r(z)\in U\cap V$. So by (3) in the description one of the points $p$ and $r(p)$ is some
$q_d$, and the other one is in $P_d$. We verify the three conditions of (1) for $A$.

*The set $A\cap C$ is closed in $C$.* Otherwise there is a sequence $z_0,z_1,\dots$ in $A\cap C$ with a limit $x\in C\setminus A$. Then
$r(x)=q_d$ for some $d$. The points $z_n=r(z_n)$ converge to $r(x)=q_d$. But $\{x,z_0,z_1,\dots\}$ is a closed set which does not contain
$q_d$, a contradiction.

*The condition for points $x\in C\setminus A$ and $m\in\mathbb N$.* If it fails, there are points $q_{(m,s_n)}\in A$ such that $s_n$ begins with
$x|n$. They converge to $x$, so $r(x)=q_d$ for some $d$, and the points $q_{(m,s_n)}=r(q_{(m,s_n)})$ converge to $q_d$.
The sets $\{x\}\cup\{q_{(m,s_n)}:n\ge k\}$ are closed, and for large $k$ they do not contain $q_d$, because the length of $s_n$ is at least $n$. This is a contradiction.

*The set $A\cap P_d$ is countable if $q_d\notin A$.* Suppose that it is uncountable. Then $q_d\in\overline A$, so $x=r(q_d)$ is in $P_d$. Choose
$t\in A\cap P_d$ with $t\ne x$, and choose $n$ such that $G=[t|n]$ does not contain $x$. Let $H=C\setminus G$. The open sets $G^{*}$ and $H^{*}$ of (2) are disjoint, with
$t\in G^{*}$ and $x\in H^{*}$. The closed set $F=X\setminus r^{-1}(H^{*})$ does not contain $q_d$, so $F\cap P_d$ is
countable. But $F$ contains $r^{-1}(G^{*})$, which is a neighbourhood of $t=r(t)$, so $F\cap P_d$ contains a nonempty relatively open subset
of $P_d$. This is a contradiction. $\blacksquare$
