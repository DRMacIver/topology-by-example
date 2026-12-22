---
value: true
status: lean
lean: TopologyByExample.WideSetLayers.closedRetracts
---
Let $r\colon X\to X$ be a retraction onto $A$. If $p\in\overline A\setminus A$, then $p$ and $r(p)$ have no disjoint neighbourhoods $U$ and $V$, because
$U\cap r^{-1}(V)$ would contain a point $z\in A$, and $z=r(z)\in U\cap V$. So by (3) in the description one of the points $p$ and $r(p)$ is some
$q_d$, and the other one is in $P_d$. We verify the three conditions of (1) for $A$.

*The set $A\cap C$ is closed in $C$.* By (4) it suffices to show that $A\cap S$ is closed for every small closed set $S\subseteq C$. Let $x\in\overline{A\cap S}$, and suppose that $x\notin A$. Then
$r(x)=q_d$ for some $d$. The set $S$ is closed in $X$, so $r^{-1}(X\setminus S)$ is a neighbourhood of $x$, and it contains a point $z\in A\cap S$. But $r(z)=z\in S$, a contradiction.

*The condition for points $x\in C\setminus A$ and $m\in\mathbb N$.* Suppose that it fails. Choose a finite set $F\subseteq\Gamma$ with $[x|F]\cap A=\varnothing$, and choose $i_n$ and $w_n$ as in
(5). Let $\mathcal F$ be a free ultrafilter on $\mathbb N$, and let $w\in[x|F]$ be the limit of the points $w_n$ along $\mathcal F$. The points $q_{(m,i_n)}\in A$ converge to
$w$ along $\mathcal F$, and $w\notin A$. So $r(w)=q_d$ for some $d$, and the points $q_{(m,i_n)}=r(q_{(m,i_n)})$ converge to $q_d$ along $\mathcal F$. But for large $k$ the closed
set $T_k$ does not contain $q_d$, a contradiction.

*The set $A\cap P_d$ is small if $q_d\notin A$.* Suppose that it is not small. Then $q_d\in\overline A$, so $x=r(q_d)$ is in $P_d$. Choose
$t\in A\cap P_d$ with $t\ne x$, and choose a finite set $F$ such that $G=[t|F]$ does not contain $x$. Let $H=C\setminus G$. The open sets $G^{*}$ and $H^{*}$ of (2) are disjoint, with
$t\in G^{*}$ and $x\in H^{*}$. The closed set $E=X\setminus r^{-1}(H^{*})$ does not contain $q_d$, so $E\cap P_d$ is
small. But $E$ contains $r^{-1}(G^{*})$, which is a neighbourhood of $t=r(t)$, so $E\cap P_d$ contains a nonempty relatively open subset
of $P_d$. This is a contradiction. $\blacksquare$
