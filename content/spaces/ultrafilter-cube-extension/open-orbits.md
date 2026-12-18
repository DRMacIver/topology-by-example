---
value: false
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.not_openOrbitsSpace
---
Call a point of $X$ *separated* if it has disjoint open neighbourhoods with every other point.
A homeomorphism of $X$ carries separated points to separated points. We show that the zero
vector $0\in Y$ (every coordinate equal to $0$) is separated, that no point of a face $K_p$ is
separated, and that every neighbourhood of $0$ meets a face. The orbit of $0$ under the
homeomorphism group then contains only separated points and is not a neighbourhood of $0$.

*Faces have empty interior.* Let $O\subseteq Y$ be open and $w\in O$. A basic cylinder about $w$
inside $O$ prescribes finitely many coordinates. Since $P$ is infinite, there is $q\in P$ such that
$(\{p\},q)$ is not prescribed; the set $\{p\}$ is countable, hence small. Give the point $w$ the
value $1-\mathbf 1_{\{p\}}(q)$ at $(\{p\},q)$. The result lies in the cylinder, hence in $O$, and
outside $K_p$, because every point of $K_p$ takes the value $\mathbf 1_{\{p\}}(q)$ at this
coordinate.

*No point of a face is separated.* Let $z\in K_p$, let $U$ be an open set containing $a_p$ and let
$B$ be an open set containing $z$. We may assume $B\subseteq Y$. There is an open set $V\subseteq Y$
containing $K_p$ with $V\setminus K_p\subseteq U$. The set $V\cap B$ is open in $Y$ and contains
$z$, so by the previous paragraph it contains a point outside $K_p$. That point lies in
$U\cap B$. Hence $z$ and $a_p$ have no disjoint neighbourhoods.

*The zero vector is separated.* The open subspace $Y$ is compact Hausdorff, so $0$ is separated
from every other point of $Y$ by disjoint open subsets of $Y$, which are open in $X$. Now let
$p\in P$. The coordinate $(\{p\},p)$ takes the value $1$ on $K_p$ and the value $0$ at $0$, so
$0\notin K_p$. As $K_p$ is compact, there are disjoint open sets $W\ni 0$ and $V\supseteq K_p$ of
$Y$. Then $W$ and $\{a_p\}\cup(V\setminus K_p)$ are disjoint open subsets of $X$ containing $0$
and $a_p$.

*Every neighbourhood of $0$ meets a face.* Let $W$ be a neighbourhood of $0$. It contains a cylinder
about $0$ prescribing finitely many coordinates $(S_1,q_1),\dots,(S_k,q_k)$. The set of labels
outside $S_1\cup\dots\cup S_k$ is large, hence nonempty; let $p$ be such a label. Define $z\in Y$
by $z(S,q)=\mathbf 1_{\{p\}}(q)$ if $p\in S$ and $z(S,q)=0$ otherwise. Then $z\in K_p$, and $z$
agrees with $0$ at each $(S_i,q_i)$ because $p\notin S_i$. So $z\in W\cap K_p$.

Suppose the orbit of $0$ were open. By the last paragraph it contains some $z\in K_p$, so a
homeomorphism carries $0$ to $z$. Then $z$ would be separated, contrary to the fact that no point
of a face is separated. Hence the orbit of $0$ is not open. $\blacksquare$
