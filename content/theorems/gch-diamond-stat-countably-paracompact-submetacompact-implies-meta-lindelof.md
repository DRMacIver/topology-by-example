---
name: Under GCH and $\diamondsuit_{\mathrm{stat}}$, countably paracompact submetacompact spaces of small density and countable $\pi$-character are meta-Lindelöf
kind: implication
hypotheses: [countably-paracompact, submetacompact, countable-pi-character, density-at-most-c]
conclusion: meta-lindelof
axioms: [gch, diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondStatUnivBridge.diamondMetaLindelof_metaLindelofSpace
---
## Statement

Assume the [generalized continuum hypothesis](../axioms/gch.md) and
[diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Every [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) space with
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most the continuum](../properties/density-at-most-c.md)
is [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Let $X$ be such a space. If $X$ is empty, every open cover is
point-countable; otherwise proceed as follows. The generalized continuum
hypothesis gives $\mathfrak c=\aleph_1$ and $2^{\aleph_1}=\aleph_2$. So
there is a dense set
$\{d_\beta:\beta<\omega_1\}$, possibly with repetitions. Write
$D_\delta=\{d_\beta:\beta<\delta\}$. Call an indexed family
$(C_i)_{i\in I}$ of closed sets *discrete* if every point has an open
neighbourhood that meets $C_i$ for at most one index $i$. The $C_i$ are then
pairwise disjoint, and the union of any subfamily is closed.

*Expansion by colours.* Let $(C_i)_{i\in I}$ be a discrete family of
closed sets and $p:I\to\mathbb N$. For each $k$ let $A_k$ be the union
of the $C_i$ with $p(i)=k$, a closed set, and let $F_n=\bigcup_{k\ge n}A_k$.
The closed sets $F_n$ decrease and have empty intersection. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](countably-paracompact-decreasing-closed-sets.md)
there are decreasing open sets $G_n\supseteq F_n$ with
$\bigcap_n\overline{G_n}=\varnothing$. A point outside $\overline{G_n}$ has
the neighbourhood $X\setminus\overline{G_n}$, which misses $G_k$ for all
$k\ge n$. So the family $(G_k)_k$ is locally
finite, and $C_i\subseteq G_{p(i)}$ for every $i$.

*A discrete family of nonempty closed sets has at most $\aleph_1$ members.*
Otherwise some discrete family of nonempty closed sets has distinct members
$C_T$ indexed by the sequences $T=(T_k)_{k\in\mathbb N}$ of subsets of
$\omega_1$, as there are $2^{\aleph_1}=\aleph_2$ such sequences. Choose
$x_T\in C_T$. Let $p(T)$ be the least $k$ with
$x_T\notin\overline{\{d_\beta:\beta\in T_k\}}$ if there is one, and $0$
otherwise. Take a locally finite open family $(U_k)$ with
$C_T\subseteq U_{p(T)}$ for all $T$, and consider the sequence
$T_k=\{\beta:d_\beta\in U_k\}$. The point $x_T$ lies in only finitely many
of the sets $\overline{U_k}$. So for $k=p(T)$ it is not in the closure of
$\{d_\beta:d_\beta\in U_k\}$, which is $\overline{U_k}$ by density.
But $x_T\in U_k$, a contradiction.

*Point-countable expansions.* Let $(C_\alpha)_{\alpha<\omega_1}$ be a
discrete family of closed sets, possibly empty, with $C_\alpha\subseteq G_\alpha$
and $G_\alpha$ open. We find open sets $W_\alpha$ with
$C_\alpha\subseteq W_\alpha\subseteq G_\alpha$ such that every point lies in
only countably many of them. Let
$$
S=\{\delta<\omega_1: C_\alpha\cap\overline{D_\delta}\ne\varnothing
\text{ for some }\alpha\ge\delta\}.
$$

Suppose $S$ is [stationary](../glossary/club-and-stationary-sets.md). For
$\delta\in S$ choose $\alpha(\delta)\ge\delta$ and
$x_\delta\in C_{\alpha(\delta)}\cap\overline{D_\delta}$. The set $E'$ of
$\delta$ with $\alpha(\beta)<\delta$ for all $\beta\in S\cap\delta$ contains
a club, and $\alpha$ is injective on $S\cap E'$. As
$\mathfrak c=\aleph_1$, there is an injection $c$ from the subsets of
$\mathbb N$ to $\omega_1$. A sequence $(T_k)$ of subsets of $\omega_1$ is
coded by the function $\beta\mapsto c(\{k:\beta\in T_k\})$ from
$\omega_1$ to $\omega_1$. Diamond for the constant system with
value $S$ then gives sequences $(T^\delta_k)_k$ of subsets of $\delta$ such
that, for every sequence $(T_k)$ of subsets of $\omega_1$, the set of
$\delta\in S$ with $T^\delta_k=T_k\cap\delta$ for all $k$ is stationary.
For $\delta\in S\cap E'$ let $p(\alpha(\delta))$ be the least $k$ with
$x_\delta\notin\overline{\{d_\beta:\beta\in T^\delta_k\}}$ if there is one.
Let $p$ be $0$ at all other places. Take a locally finite open family
$(U_k)$ with $C_\alpha\subseteq U_{p(\alpha)}$, and $\delta\in S\cap E'$ with
$T^\delta_k=\{\beta<\delta:d_\beta\in U_k\}$ for all $k$. By local finiteness
$x_\delta$ is not in the closure of $U_k\cap D_\delta$ for $k=p(\alpha(\delta))$.
But $U_k$ is an open neighbourhood of $x_\delta$, and
$x_\delta\in\overline{D_\delta}$, a contradiction.

So there is a club $E$ disjoint from $S$. For $\alpha<\omega_1$ let
$\delta(\alpha)$ be the largest element of $E$ up to $\alpha$, or $0$ if
there is none, and put
$W_\alpha=G_\alpha\setminus\overline{D_{\delta(\alpha)}}$. Since
$\delta(\alpha)\notin S$ or $D_{\delta(\alpha)}=\varnothing$, this set
contains $C_\alpha$. If $d_\beta\in W_\alpha$ then $\delta(\alpha)\le\beta$,
so $\alpha$ is smaller than the first element of $E$ above $\beta$. Hence
each $d_\beta$ lies in only countably many $W_\alpha$. Let $x\in X$ have the
countable local $\pi$-base $\mathcal B$. Each $W_\alpha$ containing $x$
contains some $B\in\mathcal B$. Each such $B$ contains some $d_\beta$, so it
is contained in only countably many $W_\alpha$. So $x$ lies in only countably
many of them.

The same holds for a discrete family $(C_i)_{i\in I}$ of nonempty closed sets
with any index set $I$. By the bound above there is an injection
$e:I\to\omega_1$. Put $C'_{e(i)}=C_i$ and $G'_{e(i)}=G_i$, and let
$C'_\alpha=G'_\alpha=\varnothing$ for $\alpha$ outside the image of $e$.
The family $(C'_\alpha)$ is discrete, and the sets $W_{e(i)}$ obtained for it
are as required.

*The refinement.* Let $\mathcal U$ be an open cover and
$(\mathcal V_n)$ a sequence of open refinements covering $X$ such that every
point lies in only finitely many members of some $\mathcal V_n$. Fix $n$, and
let $H_k$ be the set of points in at most $k$ members of $\mathcal V_n$. It is
closed, since a point in $k+1$ members has their intersection as a
neighbourhood missing $H_k$. By induction on $k$ we find a point-countable
family $\mathcal W_k$ of open sets, each contained in a member of
$\mathcal U$, that covers $H_k$. As $\mathcal V_n$ covers $X$, the set $H_0$
is empty, and $\mathcal W_0=\varnothing$ will do.

Given $\mathcal W_k$, let $Z=H_{k+1}\setminus\bigcup\mathcal W_k$. This set is
closed, and each of its points is in exactly $k+1$ members of
$\mathcal V_n$. For a set $s\subseteq\mathcal V_n$ of $k+1$ members let
$C_s=Z\cap\bigcap s$. Every point of $Z$ lies in exactly one $C_s$, the one
for which $s$ is the set of members of $\mathcal V_n$ containing it. If
$x\in C_s$, the open set $\bigcap s$ contains $x$ and meets no $C_t$ with
$t\ne s$, since a point of $C_t\cap\bigcap s$ would lie in every member of
$s\cup t$, which has more than $k+1$ elements. If $x\notin Z$, the open set
$X\setminus Z$ contains $x$ and meets no $C_s$. So every point has an open
neighbourhood meeting at most one $C_s$. Each $C_s$ is closed. Indeed, a point
outside $Z$ has the neighbourhood $X\setminus Z$, and a point of
$Z\setminus C_s$ lies in some $C_t$ with $t\ne s$ and has the neighbourhood
$\bigcap t$, which misses $C_s$. Hence the nonempty $C_s$ form a discrete
family of closed sets.

Choose a point-countable family of open sets $W_s$ with
$C_s\subseteq W_s\subseteq\bigcap s$, and add these sets to $\mathcal W_k$
to get $\mathcal W_{k+1}$. As $s$ is nonempty, each $W_s$ is contained in a
member of $\mathcal V_n$, and hence in a member of $\mathcal U$.

The union of the countably many families obtained in this way, over all $n$
and $k$, is point-countable, and each of its members is open and contained in
a member of $\mathcal U$. It covers $X$, since every point lies in only
finitely many members of some $\mathcal V_n$, and so in $H_k$ for that $n$ and
some $k$. $\blacksquare$
