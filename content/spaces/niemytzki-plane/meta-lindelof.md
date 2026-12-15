---
value: false
status: lean
lean: TopologyByExample.SatV2.not_metaLindelofSpace
---
Cover the plane by the open upper half-plane together with the sets $D_p$, $p\in\mathbb R$, where $D_p$ consists of
the axis point $(p,0)$ and the open disc of radius $1$ tangent to the axis at it. Suppose $\mathcal V$ were a
point-countable open refinement. For each $p$ choose $V_p\in\mathcal V$ containing $(p,0)$. The only axis point of
$D_p$ is $(p,0)$, so $V_p\ne V_q$ for $p\ne q$. Each $V_p$ contains the open disc of some radius $r_p>0$ tangent
at $(p,0)$.

For $m\ge1$ and an integer $k$ let $S_{m,k}$ be the set of $p$ with $r_p\ge1/m$ and $|p-k/m|<1/m$. Every real $p$
lies in some $S_{m,k}$ (take $m$ with $1/m\le r_p$ and then $k$ with $|p-k/m|<1/m$), so some $S_{m,k}$ is uncountable.
For $p\in S_{m,k}$ the point $z=(k/m,1/m)$ satisfies $(k/m-p)^2+(1/m-1/m)^2=(k/m-p)^2<1/m^2$, so $z$ lies in the open disc of radius
$1/m$ centred at $(p,1/m)$ (tangent at $(p,0)$), which is contained in $V_p$. Thus $z$ belongs to $V_p$ for all $p$ in the uncountable set
$S_{m,k}$, and these $V_p$ are pairwise distinct members of $\mathcal V$, contradicting point-countability. Hence the
plane is not meta-Lindelöf. $\blacksquare$
