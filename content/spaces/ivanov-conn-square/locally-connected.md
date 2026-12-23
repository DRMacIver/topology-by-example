---
value: false
status: lean
lean: TopologyByExample.IvanovConnSquare.not_locallyConnectedSpace
---
We show that the factor $X$ is not locally connected. The square is [compact](compact.md) and the first projection maps it onto the Hausdorff space $X$. Since [Hausdorff images of compact locally connected spaces are locally connected](../../theorems/compact-locally-connected-image.md), the square is then not locally connected either.

Consider a stage $\alpha\ge1$ at which a point $p$ is split. For $x\in X$ let $\delta(x)$ be the distance from $x|_\alpha$ to $p$ in the pseudometric of that stage. If $\delta(x)>0$, then $x_\alpha=\varphi(x|_\alpha)$, where $\varphi$ is composed of continuous bump functions $\varphi_r$ with pairwise disjoint closed supports $P_r$ that do not contain $p$: there is a value $e\in[0,1]$ such that $\varphi_r=e$ outside $P_r$, and $\varphi$ agrees with $\varphi_r$ on $P_r$ and has the value $e$ outside all the sets $P_r$. Moreover $\varphi$ takes each value of a dense sequence in $[0,1]$ at points arbitrarily near $p$. Let $u\ne e$ be such a value.

Every point of the stage $\alpha$ is the restriction of a point of $X$. So there are points $x_n\in X$ with $0<\delta(x_n)<\frac1{n+1}$ and $(x_n)_\alpha=u$. Let $z$ be a cluster point of the sequence $(x_n)$. Then $\delta(z)=0$, so $z|_\alpha=p$, and $z_\alpha=u$. The set $U=\{x\in X:x_\alpha\ne e\}$ is an open neighbourhood of $z$. Let $W\subseteq U$ be a neighbourhood of $z$, and choose $n$ with $x_n\in W$. Since $u\ne e$, there is $r$ with $x_n|_\alpha\in P_r$. The sets
$$O=\{x\in X:\varphi_r(x|_\alpha)\ne e\},\qquad O'=\{x\in X:x|_\alpha\notin P_r\}$$
are open and disjoint, with $x_n\in O$ and $z\in O'$. They cover $U$: if $x\in U$ and $x|_\alpha\in P_r$, then $\delta(x)>0$ and $\varphi_r(x|_\alpha)=x_\alpha\ne e$. So $W$ is not connected. Hence $z$ has no connected neighbourhood contained in $U$. $\blacksquare$
