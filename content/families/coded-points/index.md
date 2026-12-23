---
name: Spaces of coded points
parameters: a set $M$ with more than one element
conditions:
  - {id: small, statement: '$|M|\le\mathfrak c$', lean: 'Cardinal.mk M ≤ Cardinal.continuum'}
  - {id: medium, statement: '$\mathfrak c<|M|\le2^{\mathfrak c}$', lean: 'Cardinal.continuum < Cardinal.mk M ∧ Cardinal.mk M ≤ 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|M|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk M'}
lean:
  binders: "(M : Type) [Nontrivial M]"
  space: "TopologyByExample.CodedPoints M false"
  module: TopologyByExample.Spaces.CodedPoints
forms:
  subject: a space of coded points
---
## Definition

Let $M$ be a set with more than one element, and let $N=M^{\mathbb N}$ be the set of all sequences in $M$. The cardinality $|N|$ satisfies $|N|^{\aleph_0}=|N|\ge\mathfrak c$.

A *point* is a tuple $t=(k,\xi,D,S,x)$. Here $k\in\mathbb N$ is the *level* $\ell(t)$ of $t$, $\xi$ is an element of $N$, $D=(D_i)_{i\in\mathbb N}$ is a sequence in $N$, $S=(S_i)_{i\in\mathbb N}$ is a sequence of subsets of $\mathbb N$, and $x=(x_i)_{i\in\mathbb N}$ is a sequence in $[0,1]$. Let $T$ be the set of all points. It has cardinality $|N|$. For $t\in T$ and a set $A\subseteq N$ let $t[A]=x_i$ for the least $i$ with $\{m:D_m\in A\}=S_i$, and let $t[A]=0$ if there is no such $i$.

A *coordinate* is a triple $c=(p,E,n)$ that consists of a point $p$, a sequence $E$ of points and a number $n\in\mathbb N$. The *height* of $c$ is $h(c)=\min\{n,1\}$. There are $|N|$ coordinates, so we can assign different subsets $A_c$ of $N$ to them. For a point $t$ let
$$
t(c)=\begin{cases}1&\text{if }t=p,\\0&\text{if }t\ne p\text{, and }t\text{ is a term of }E\text{ or }\ell(t)<h(c),\\t[A_c]&\text{otherwise.}\end{cases}
$$
The space is the set $T$ with the coarsest topology for which all functions $t\mapsto t(c)$ are continuous. Let $\Gamma$ be the set of all coordinates.

## Description

For $z\in[0,1]^{\Gamma}$ and $k\in\mathbb N$ let $z^{(k)}$ be the function with $z^{(k)}(c)=z(c)$ if $h(c)\le k$, and $z^{(k)}(c)=0$ if $h(c)>k$. We use the following facts.

1. *Let $J\subseteq\Gamma$ and $B\subseteq T$ be countable, let $z\in[0,1]^{\Gamma}$ and $k\in\mathbb N$. Then there is a point $t\in T\setminus B$ of level $k$ with $t(c)=z^{(k)}(c)$ for all $c\in J$.* We can assume that $J$ is not empty, and we write $J=\{c_0,c_1,\dots\}$, possibly with repetitions. There is a sequence $D$ in $N$ such that, for any $i$ and $j$ with $c_i\ne c_j$, some term of $D$ is in exactly one of the different sets $A_{c_i}$ and $A_{c_j}$. Put $S_i=\{m:D_m\in A_{c_i}\}$ and $x_i=z(c_i)$, and consider the points $t_\xi=(k,\xi,D,S,x)$ with $\xi\in N$. If $\{m:D_m\in A_{c_i}\}=S_j$, then $c_i=c_j$ and $x_j=z(c_i)$. So $t_\xi[A_c]=z(c)$ for all $c\in J$. The points $t_\xi$ are different, and $N$ is uncountable. So there is a $\xi$ such that $t_\xi$ is not in $B$, and for no $c=(p,E,n)$ in $J$ it is equal to $p$ or to a term of $E$. For $c\in J$ we then have $t_\xi(c)=0$ if $h(c)>k$, and $t_\xi(c)=t_\xi[A_c]=z(c)$ otherwise.
2. *The map $t\mapsto(t(c))_{c\in\Gamma}$ is a homeomorphism of $T$ to a dense subspace of $[0,1]^{\Gamma}$.* If $p$ and $q$ are different points and $E$ is the constant sequence $q$, then the coordinate $(p,E,0)$ separates $p$ from $q$. A nonempty basic open set of the power restricts only finitely many coordinates. It contains some $z$, and by (1) it contains the image of a point whose level is at least the heights of these coordinates.
3. *Let $E$ be a sequence of points, let $n\in\mathbb N$, and let $h$ be the height of the coordinates $(p,E,n)$, which does not depend on $p$. If each point of a set $B\subseteq T$ is a term of $E$ or has a level less than $h$, then $B$ is closed and discrete. In particular, all countable subsets of $T$ are closed and discrete.* For every point $p$ the points $t$ with $t(p,E,n)>0$ form a neighbourhood of $p$ that contains no point of $B$ other than $p$. A nonempty countable set is the set of terms of some sequence $E$.
4. *Let $\zeta_\xi$ be the point $(0,\xi,D,S,x)$ for which all $D_i$ are equal to $\xi$, all $S_i$ are empty and all $x_i$ are $0$. Then $\zeta_\xi(c)=1$ if $c$ has the form $(\zeta_\xi,E,n)$, and $\zeta_\xi(c)=0$ for all other $c$.* All sets $S_i$ and all numbers $x_i$ of $\zeta_\xi$ are trivial, so $\zeta_\xi[A]=0$ for every $A\subseteq N$. By (3) with $n=1$, where $h=1$, every set of points $\zeta_\xi$ is closed and discrete.
5. *Let $V_\xi$ be a neighbourhood of $\zeta_\xi$ for every $\xi\in N$, and let $N_0,N_1,\dots$ be uncountable subsets of $N$. Suppose that there is a $k$ such that, for every $\xi$ in one of the sets $N_i$, the set $V_\xi$ contains a basic neighbourhood of $\zeta_\xi$ that restricts only coordinates of height at most $k$. Then there are different $\xi_i\in N_i$ such that $\bigcap_iV_{\xi_i}$ is not empty.* Let $\Gamma_\xi$ be the finite set of coordinates that are restricted by the neighbourhood of $\zeta_\xi$, and let $F_\xi$ be the finite set of all $\eta\in N$ such that $\eta=\xi$ or $\Gamma_\xi$ contains a coordinate of the form $(\zeta_\eta,E,n)$. We first choose $\xi_i\in N_i$ with $\xi_i\notin F_{\xi_j}$ for $i\ne j$. For an uncountable set $P\subseteq N$ there are only finitely many $\xi$ such that $\{\eta\in P:\xi\notin F_\eta\}$ is countable. Otherwise, take a countably infinite set of such $\xi$. The union of the corresponding countable sets does not contain all of $P$, and for any other $\eta\in P$ the set $F_\eta$ would be infinite. Apply this to $P=N_i$ for every $i$. As $N_0$ is uncountable, there is a $\xi_0\in N_0$ for which the sets $N_i'=\{\eta\in N_i\setminus F_{\xi_0}:\xi_0\notin F_\eta\}$ are all uncountable. We continue in the same way with the sets $N_1',N_2',\dots$ and choose $\xi_1\in N_1'$, and so on. The points $\xi_i$ are different, since $\xi_i\in F_{\xi_i}$. Now let $z(c)=1$ if there is an $i$ with $c\in\Gamma_{\xi_i}$ and $c$ of the form $(\zeta_{\xi_i},E,n)$, and let $z(c)=0$ for all other $c$. Let $c\in\Gamma_{\xi_i}$. If $c$ has the form $(\zeta_\eta,E,n)$, then $\eta\in F_{\xi_i}$, and so $\eta\ne\xi_j$ for all $j\ne i$. By (4) it follows that $z(c)=\zeta_{\xi_i}(c)$. Since $h(c)\le k$, we also have $z^{(k)}(c)=z(c)$. By (1) there is a point $t$ of level $k$ with $t(c)=z(c)$ for all $c\in\bigcup_i\Gamma_{\xi_i}$, and it is in $V_{\xi_i}$ for every $i$.

The space is [completely regular](values/completely-regular.md), [connected](values/connected.md) and [locally connected](values/locally-connected.md), but it has [no countable dispersion set](values/has-countable-dispersion-set.md). It satisfies the [countable chain condition](values/countable-chain-condition.md), and it is [anticompact](values/anticompact.md). It is neither [separable](values/separable.md) nor [countably tight](values/countable-tightness.md), and it is neither [metacompact](values/metacompact.md) nor [countably paracompact](values/countably-paracompact.md). It is [pseudocompact](values/pseudocompact.md) but not [countably metacompact](values/countably-metacompact.md). The [layered space of coded points](../layered-coded-points/index.md) is a countably metacompact variant.
