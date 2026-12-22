---
value: true
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.weaklyLindelofSpace
---
*$Y$ is dense in $X$.* Let $p\in P$ and let $U$ be a neighbourhood of $a_p$. It contains
$\{a_p\}\cup(V\setminus K_p)$ for an open set $V\supseteq K_p$ of $Y$. The face $K_p$ is nonempty:
it contains the point $z$ with $z(S,q)=\mathbf 1_{\{p\}}(q)$ if $p\in S$ and $z(S,q)=0$ otherwise.
A basic cylinder in $V$ about $z$ prescribes finitely many coordinates. The set $\{p\}$ is countable,
hence small, and $P$ is infinite, so some coordinate $(\{p\},q)$ is not among them. Giving $z$ the
value $1-\mathbf 1_{\{p\}}(q)$ at $(\{p\},q)$ gives a point that stays in the cylinder and lies
outside $K_p$, since every point of $K_p$ takes the value $\mathbf 1_{\{p\}}(q)$ there. This point
lies in $V\setminus K_p\subseteq U$, so $U$ meets $Y$.

The cube $Y$ is compact, hence Lindelöf, and dense in $X$. A space with a dense Lindelöf subspace is
[weakly Lindelöf](../../theorems/dense-lindelof-subspace-implies-weakly-lindelof.md).
$\blacksquare$
