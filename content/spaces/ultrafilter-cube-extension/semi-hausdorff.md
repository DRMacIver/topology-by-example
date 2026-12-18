---
value: false
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.not_semiHausdorffSpace
---
A set $U$ is *regular open* if $U=\operatorname{int}\overline U$.

*Claim: a regular open set $U$ containing $a_p$ contains $K_p$.* Since $U$ is open, there is an
open set $V\subseteq Y$ with $K_p\subseteq V$ and $V\setminus K_p\subseteq U$. We show
$V\subseteq\overline U$. Let $w\in V$ and let $O$ be an open neighbourhood of $w$; we may assume
$O\subseteq Y$. The set $V\cap O$ is open in $Y$ and contains $w$, so it contains a basic cylinder
about $w$, which prescribes finitely many coordinates. The set $\{p\}$ is countable, hence small,
and $P$ is infinite, so there is $q\in P$ such that $(\{p\},q)$ is not prescribed. Give $w$ the
value $1-\mathbf 1_{\{p\}}(q)$ at $(\{p\},q)$. The resulting point lies in the cylinder, hence in
$V\cap O$, and outside $K_p$, since every point of $K_p$ takes the value $\mathbf 1_{\{p\}}(q)$
there. So it lies in $(V\setminus K_p)\cap O\subseteq U\cap O$. Hence $V\subseteq\overline U$. As
$V$ is open in $X$, we get $V\subseteq\operatorname{int}\overline U=U$, and so $K_p\subseteq U$.

Now fix $p\in P$ and a point $z\in K_p$; the face is nonempty, for instance
$z(S,q)=\mathbf 1_{\{p\}}(q)$ if $p\in S$ and $z(S,q)=0$ otherwise lies in it. The points $a_p$
and $z$ are distinct. By the claim, every regular open set containing $a_p$ contains $z$, so no
regular open set contains $a_p$ and omits $z$. $\blacksquare$
