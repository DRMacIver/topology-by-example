---
name: Separation axioms in norm-shell bouquets
kind: transfer
operator: norm-shell-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t2, result.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~arg1.t2, ~arg1.paracompact, result.normal]
  - [~result.normal, arg1.normal]
  - [~arg1.t2, ~arg1.paracompact, result.paracompact]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.ShellBouquet.meagre_separation
lean_proof: "TopologyByExample.ShellBouquet.meagre_separation X"
---
## Statement

The [norm-shell bouquet](../operators/norm-shell-bouquet.md) over a [$T_1$ space](../properties/t1.md) is a $T_1$ space, and over a [Hausdorff space](../properties/t2.md) it is Hausdorff. The bouquet over a space $X$ is a [Urysohn space](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property. If $X$ is a [paracompact](../properties/paracompact.md) Hausdorff space, then the bouquet is paracompact and [normal](../properties/normal.md). If the bouquet is paracompact or normal, then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split Erdős space](../spaces/erdos-split-dispersion-meagre/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-meagre/t2.md), [regular](../spaces/erdos-split-dispersion-meagre/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-meagre/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-meagre/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. For $V\subseteq X$ and $U\subseteq Y$ with $U\cap P\subseteq\{p\}$ let $C(U,V)$ be the set of all points $c_x(y)$ with $x\in V$ and $y\in U$. For open $U\ni p$ and open $V$ these sets are open, and they form neighbourhood bases at the points of $X$. If $U$ and $V$ are closed, so is $C(U,V)$. Write $\pi$ for the *projection* of the bouquet to $Y$, given by $\pi(c_x(y))=y$ and $\pi(q)=q$ for $q\in P\setminus\{p\}$. It is continuous. The space $X$ is a closed subspace of the bouquet.

The Urysohn property, the functional Hausdorff property, regularity and complete regularity pass to subspaces, and normality and paracompactness pass to closed subspaces. This proves all the implications from the bouquet to $X$. For the converses, note that $Y$ is completely regular, since it is normal and Hausdorff.

*$T_1$, Hausdorff and Urysohn spaces.* Let $z\ne w$. If $\pi(z)\ne\pi(w)$, then inverse images under $\pi$ of disjoint closed neighbourhoods in $Y$ separate the two points. Otherwise $z=c_x(y)$ and $w=c_{x'}(y)$ with $x\ne x'$ and $y\in\{p\}\cup(Y\setminus P)$. If $y\notin P$, let $U$ be a closed neighbourhood of $y$ in $Y$ that misses $P$, and use $\{x\}\times U$ and $\{x'\}\times U$. If $y=p$, let $U$ be a closed neighbourhood of $p$ with $U\cap P=\{p\}$, and use the sets $C(U,V)$ and $C(U,V')$, where $V\ni x$ and $V'\ni x'$ are open with $x'\notin V$ and $x\notin V'$ if $X$ is $T_1$, disjoint and open if $X$ is Hausdorff, and disjoint closed neighbourhoods if $X$ is a Urysohn space.

*Regular and completely regular spaces.* Let $W$ be an open neighbourhood of a point $z$. If $z=c_x(y)$ with $y\notin P$, let $\varphi:Y\to[0,1]$ be continuous with $\varphi(y)=1$ and with support in $c_x^{-1}(W)\setminus P$. Use $\varphi$ on the copy with index $x$ and the value $0$ elsewhere. If $z=q\in P\setminus\{p\}$, then $W$ contains $\pi^{-1}(U)$ for some open $U\ni q$, and we compose $\pi$ with a function on $Y$. In both cases we get a continuous function that is $1$ at $z$ and vanishes off $W$, whatever $X$ is, and so also a closed neighbourhood of $z$ in $W$. If $z\in X$, choose open $U_1\ni p$ and $V_1\ni z$ with $C(U_1,V_1)\subseteq W$. If $X$ is regular, then $C(U,V)$ is a closed neighbourhood of $z$ in $W$ for closed neighbourhoods $U\subseteq U_1$ of $p$ and $V\subseteq V_1$ of $z$. If $X$ is completely regular, take continuous functions $f:X\to[0,1]$ with $f(z)=1$ that vanishes off $V_1$ and $\varphi:Y\to[0,1]$ with $\varphi(p)=1$ and with support in $U_1$. Put $F(c_x(y))=f(x)\varphi(y)$, and let $F$ be $0$ on $P\setminus\{p\}$. This function is continuous on the open sets $C(U_1,X)$ and $\pi^{-1}(Y\setminus\operatorname{supp}\varphi)$, which cover the bouquet.

*Functionally Hausdorff spaces.* Again two points with different images in $Y$ are separated by the composition of $\pi$ with a function on $Y$. Let $z=c_x(y)$ and $w=c_{x'}(y)$ with $x\ne x'$ and $y\in\{p\}\cup(Y\setminus P)$. Take a continuous $f:X\to[0,1]$ with $f(x)\ne f(x')$ and a continuous $\varphi:Y\to[0,1]$ with $\varphi(y)=1$ that vanishes on the closed set $P\setminus\{p\}$. The function $F$ defined by $f$ and $\varphi$ as above is continuous on the open part of every copy and at the points of $X$. It is continuous at a point $q\in P\setminus\{p\}$ because $F\le\varphi\circ\pi$ and $\varphi(q)=0$. It separates $z$ and $w$.

*Paracompact spaces.* Let $X$ be paracompact and Hausdorff, and let $\mathcal U$ be an open cover of the bouquet. Since $Y$ is paracompact and Hausdorff and every subset of $P$ is closed, there are open sets $E_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. For each $x\in X$ there are open sets $U_x\ni p$ with $U_x\subseteq E_p$ and $V_x\ni x$ such that $C(U_x,V_x)$ is contained in a member of $\mathcal U$. Let $\mathcal W$ be a locally finite open cover of $X$ that refines the cover by the sets $V_x$. For $W\in\mathcal W$ choose $x$ with $W\subseteq V_x$ and put $O_W=U_x$. From here on the [construction for the sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-covering.md) applies. It extends the sets $C(O_W,W)$ to a locally finite open refinement of $\mathcal U$ and uses only that the model is paracompact and Hausdorff and that all subsets of $P$ are closed. So the bouquet is paracompact. It is also Hausdorff, and therefore normal.

*Semiregularity.* It is enough that every open neighbourhood $W$ of a point $z$ contains the interior of the closure of a smaller open neighbourhood $G$. For $z\notin X$ there is a closed neighbourhood in $W$. Let $z\in X$ and $C(U_1,V)\subseteq W$ with $z\in V$. Choose an open $U\ni p$ with $\overline U\subseteq U_1$, and let $G=C(U,V)$. A point of $\overline G$ has its image in $\overline U$. If it is $c_x(y)$ with $y\notin P$, then $x\in V$, because the open part of the copy with index $x$ meets $G$, and so the point lies in $C(U_1,V)$. Let $x\in X$ be an interior point of $\overline G$. Since $Y$ is a connected $T_1$ space with more than one point, $p$ is not isolated in $Y$, and neither is it isolated in $\{p\}\cup(Y\setminus P)$, which is a neighbourhood of $p$. So $\overline G$ contains a point $c_x(y)$ with $y\notin P$, and $x\in V$. Hence the interior of $\overline G$ is contained in $C(U_1,V)\subseteq W$. $\blacksquare$
