---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.perfectlyNormalSpace
---
## Proof

Since $X$ is [normal](normal.md), it suffices to show that every open set $W\subseteq X$ is a countable union of closed sets. The Sorgenfrey line $B$ is regular and [hereditarily Lindelöf](../sorgenfrey-line/hereditarily-lindelof.md), hence [perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).

*Covering $W\cap B$.* Let $K_n$ be closed neighbourhoods of $p_0$ in $Y$, meeting $P$ only in $p_0$, whose interiors form a neighbourhood base at $p_0$. Let $V_n$ be the union of the open sets $V\subseteq B$ with $c_e(K_n)\subseteq W$ for all $e\in V$; the sets $V_n$ cover $W\cap B$. Write $V_n=\bigcup_kE_{n,k}$ with $E_{n,k}$ closed in $B$. Each set $\bigcup_{e\in E_{n,k}}c_e(K_n)$ is closed in $X$ and lies in $W$.

*Covering $W\cap D$.* Choose open sets $E_d\ni d$, $d\in D$, whose closures form a discrete family, and closed neighbourhoods $K_m(d)\subseteq E_d$ of $d$, meeting $P$ only in $d$, whose interiors form a neighbourhood base at $d$. Let $Q_m$ be the set of $d\in D$ with $c_e(K_m(d))\subseteq W$ for all $e\in B$. The set $\bigcup_{d\in Q_m}\bigcup_{e\in B}c_e(K_m(d))$ is closed, lies in $W$, and these sets cover $W\cap D$.

*The rest.* Write the closed set $P$ as $\bigcap_kO_k$ with $O_k$ open in $Y$, and each open set $c_e^{-1}(W)$ as $\bigcup_mC_{e,m}$ with $C_{e,m}$ closed in $Y$. Each set $\bigcup_{e\in B}c_e(C_{e,m}\setminus O_k)$ is closed, lies in $W$, and these sets cover $W\setminus(B\cup D)$. So $W$ is a countable union of closed sets. $\blacksquare$
