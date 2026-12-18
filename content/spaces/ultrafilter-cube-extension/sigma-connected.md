---
value: true
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.sigmaConnected
---
Let $X=\bigsqcup_{n\in\mathbb N}C_n$ be a partition into closed sets, some of which may be empty.
We show that at most one $C_n$ is nonempty.

*Claim 1: a nonempty open set $O\subseteq Y$ accumulates at a large set of labels, that is,
$a_p\in\overline O$ for all $p$ in a large set.* Take $x\in O$ and a basic cylinder $B\subseteq O$
about $x$ that prescribes finitely many coordinates $(S_1,q_1),\dots,(S_k,q_k)$. Let $p$ lie outside
$S_1\cup\dots\cup S_k$; these labels form a large set. Define $z\in Y$ by
$z(S,q)=\mathbf 1_{\{p\}}(q)$ if $p\in S$ and $z(S,q)=x(S,q)$ otherwise. Then $z\in K_p$, and $z$
agrees with $x$ at the prescribed coordinates, so $z\in B$. Let $U$ be a neighbourhood of $a_p$; it
contains $\{a_p\}\cup(V\setminus K_p)$ for an open set $V\subseteq Y$ containing $K_p$. The set
$V\cap B$ is open in $Y$ and contains $z$, so it contains a basic cylinder about $z$, which
prescribes finitely many coordinates. The set $\{p\}$ is small, and $P$ is infinite, so we may
choose $q$ such that $(\{p\},q)$ is not prescribed by this cylinder. Give $z$ the value
$1-\mathbf 1_{\{p\}}(q)$ at this coordinate. The resulting point lies in the cylinder, hence in
$B\cap V$, and outside $K_p$, because every point of $K_p$ takes the value $\mathbf 1_{\{p\}}(q)$
at $(\{p\},q)$. It lies in $U\cap O$. Hence $a_p\in\overline O$.

*Claim 2: at most one $C_n$ has $C_n\cap Y$ with nonempty interior.* Call $n$ *thick* if the interior
$O_n$ of $C_n\cap Y$ in $Y$ is nonempty. Let $n,m$ be thick. By Claim 1 and because $C_n$ and $C_m$
are closed, $a_p\in\overline{O_n}\subseteq C_n$ for all $p$ in a large set $L_n$, and likewise
$a_p\in C_m$ for all $p$ in a large set $L_m$. The ultrafilter $\mathcal F$ contains $L_n\cap L_m$,
which is therefore nonempty. A label $p$ in it gives $a_p\in C_n\cap C_m$, hence $n=m$.

*Claim 3: some $n$ is thick.* The cube $Y$ is compact Hausdorff, hence a Baire space, and it is the
union of the closed sets $C_n\cap Y$. One of them has nonempty interior.

*Claim 4: $X=C_{n_0}$ for the thick index $n_0$.* Suppose $U=X\setminus C_{n_0}$ were nonempty. It
is open. It meets $Y$: if $U$ contains $a_p$, it contains $\{a_p\}\cup(V\setminus K_p)$ for some
open $V\supseteq K_p$ of $Y$, and $V$ contains a point outside $K_p$, by the argument of Claim 1
applied to a point of the nonempty face $K_p$. So $U\cap Y$ is a nonempty open subset of $Y$. It is
covered by the closed sets $C_m\cap Y$ with $m\ne n_0$, none of which has interior in $Y$ by
Claim 2. A nonempty open subset of a compact Hausdorff space is not a countable union of closed sets
with empty interior, by the Baire category theorem. This contradiction proves that $U$ is empty.
$\blacksquare$
