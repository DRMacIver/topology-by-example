---
name: Layered blade fan
arity: 1
lean: "TopologyByExample.BladeFan {arg1} (some true)"
notation: '\Phi_{1}^{\ast}({arg1})'
phrase: the layered blade fan over {arg1}
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Call two points of $C$ equivalent if they differ in only finitely many coordinates. Each equivalence class is countable and dense in $C$, so there are uncountably many classes. Distribute the classes over sets $\mathcal K_0,\mathcal K_1,\dots$ such that every $\mathcal K_n$ contains uncountably many classes, and let the *level* $\ell(c)$ of $c\in C$ be the number $n$ for which the class of $c$ is in $\mathcal K_n$. Every nonempty open subset of $C$ meets every class. So it contains, for each $n$, uncountably many points of level $n$. Let $X$ be a space, and let $K$ be the [uniform-height cone](uniform-cone.md) over the product $X\times C$. It consists of an apex, denoted by $\infty$ here, and the points $(y,t)$ with $y\in X\times C$ and $0<t\le1$. A neighbourhood of $\infty$ contains, for some $\varepsilon>0$, all points $(y,t)$ with $t<\varepsilon$. For $y\in X\times C$ the set $\{y\}\times(0,1]$ is called the *blade* of $y$. The level of the blade of a point $y=(x,c)$ is $\ell(c)$. Let $\mathcal J$ be the family of all subsets $E$ of $K$ for which there is an $n$ such that $E$ meets only countably many blades of level at least $n$. The family $\mathcal J$ is closed under subsets and finite unions.

The **layered blade fan** $\Phi_{1}^{\ast}(X)$ over $X$ is the set $K$ with the topology whose open sets are the unions of sets $U\setminus E$, where $U$ is open in $K$ and $E\in\mathcal J$. This topology is finer than the topology of $K$.

## Notes

If $X$ is empty, then both $K$ and the fan consist of the apex alone. Let $X$ be nonempty.

1. *No member of $\mathcal J$ contains a nonempty open set of $K$.* A nonempty open set of $K$ contains a set $\{x\}\times V\times\{t\}$ with $x\in X$, $t\in(0,1]$ and $V\subseteq C$ open and nonempty. For each $n$ the set $V$ contains uncountably many points $c$ of level $n$. So $\{x\}\times V\times\{t\}$ meets uncountably many blades of level $n$.
2. *Every member of $\mathcal J$ is closed and discrete in $\Phi_{1}^{\ast}(X)$,* since all its subsets are in $\mathcal J$ too. In particular, the points $(y,t)$ of a blade with $t\ge\varepsilon$ form a closed discrete set for every $\varepsilon>0$.
3. *An open set $W$ of $\Phi_{1}^{\ast}(X)$ has the same closure in $\Phi_{1}^{\ast}(X)$ as in $K$, and a closed set of $K$ has the same interior in both.* Let $z$ be in the closure of $W$ in $K$, and let $U\setminus E$ be a neighbourhood of $z$ as above. The open set $U$ meets $W$, so $U\cap W$ contains a set $U'\setminus E'$ with $\emptyset\ne U'\subseteq U$ open in $K$ and $E'\in\mathcal J$. By (1) the set $U'\setminus(E\cup E')$ is not empty, and it is contained in $W\cap(U\setminus E)$. For the second part, let $F$ be closed in $K$, and let $U\setminus E\subseteq F$ with $U$ open in $K$ and $E\in\mathcal J$. By (1), every nonempty open subset of $U$ contains a point outside $E$. So $U$ is contained in the closure of $U\setminus E$ in $K$, and hence in $F$.
4. *A function from $\Phi_{1}^{\ast}(X)$ to a regular space is continuous if and only if it is continuous on $K$. In particular, both spaces have the same continuous real functions and the same clopen sets.* Let $f$ be continuous on $\Phi_{1}^{\ast}(X)$, and let $N$ be a closed neighbourhood of $f(z)$. Then $f^{-1}(N)$ is closed in $\Phi_{1}^{\ast}(X)$ and contains a neighbourhood $U\setminus E$ of $z$. By (1) and (3) the closure of $U\setminus E$ contains $U$, and so $f(U)\subseteq N$. As the closed neighbourhoods of $f(z)$ form a neighbourhood base, $f$ is continuous at $z$ in the coarser topology. For the clopen sets, consider functions to a discrete space with two points.

If $X$ is totally disconnected and nonempty, then the apex is a [dispersion point](../theorems/layered-blade-fan-dispersion.md) of $\Phi_{1}^{\ast}(X)$, while $K$ contains an arc for each blade. For nonempty $X$ the space $\Phi_{1}^{\ast}(X)$ is [anticompact](../theorems/layered-blade-fan-small-sets.md) and [countably metacompact](../theorems/layered-blade-fan-coverings.md). The [countable blade fan](countable-blade-fan.md) and the [finite blade fan](finite-blade-fan.md) use smaller ideals.
