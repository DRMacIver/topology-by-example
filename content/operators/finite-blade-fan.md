---
name: Finite blade fan
arity: 1
lean: "TopologyByExample.BladeFan {arg1} (none)"
notation: '\Phi_{0}({arg1})'
phrase: the finite blade fan over {arg1}
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $X$ be a space, and let $K$ be the [uniform-height cone](uniform-cone.md) over the product $X\times C$. It consists of an apex, denoted by $\infty$ here, and the points $(y,t)$ with $y\in X\times C$ and $0<t\le1$. A neighbourhood of $\infty$ contains, for some $\varepsilon>0$, all points $(y,t)$ with $t<\varepsilon$. For $y\in X\times C$ the set $\{y\}\times(0,1]$ is called the *blade* of $y$. Let $\mathcal J$ be the family of all sets $E\subseteq K$ that are contained in the union of finitely many blades and for which there is an $\varepsilon>0$ such that $t\ge\varepsilon$ for all points $(y,t)\in E$. In particular, $\infty\notin E$. The family $\mathcal J$ is closed under subsets and finite unions.

The **finite blade fan** $\Phi_{0}(X)$ over $X$ is the set $K$ with the topology whose open sets are the unions of sets $U\setminus E$, where $U$ is open in $K$ and $E\in\mathcal J$. This topology is finer than the topology of $K$.

## Notes

If $X$ is empty, then both $K$ and the fan consist of the apex alone. Let $X$ be nonempty.

1. *No member of $\mathcal J$ contains a nonempty open set of $K$.* A nonempty open set of $K$ contains a set $\{x\}\times V\times\{t\}$ with $x\in X$, $t\in(0,1]$ and $V\subseteq C$ open and nonempty. The set $V$ is infinite, so $\{x\}\times V\times\{t\}$ meets infinitely many blades.
2. *Every member of $\mathcal J$ is closed and discrete in $\Phi_{0}(X)$,* since all its subsets are in $\mathcal J$ too. In particular, the points $(y,t)$ of a blade with $t\ge\varepsilon$ form a closed discrete set for every $\varepsilon>0$.
3. *An open set $W$ of $\Phi_{0}(X)$ has the same closure in $\Phi_{0}(X)$ as in $K$, and a closed set of $K$ has the same interior in both.* Let $z$ be in the closure of $W$ in $K$, and let $U\setminus E$ be a neighbourhood of $z$ as above. The open set $U$ meets $W$, so $U\cap W$ contains a set $U'\setminus E'$ with $\emptyset\ne U'\subseteq U$ open in $K$ and $E'\in\mathcal J$. By (1) the set $U'\setminus(E\cup E')$ is not empty, and it is contained in $W\cap(U\setminus E)$. For the second part, let $F$ be closed in $K$, and let $U\setminus E\subseteq F$ with $U$ open in $K$ and $E\in\mathcal J$. By (1), every nonempty open subset of $U$ contains a point outside $E$. So $U$ is contained in the closure of $U\setminus E$ in $K$, and hence in $F$.
4. *A function from $\Phi_{0}(X)$ to a regular space is continuous if and only if it is continuous on $K$. In particular, both spaces have the same continuous real functions and the same clopen sets.* Let $f$ be continuous on $\Phi_{0}(X)$, and let $N$ be a closed neighbourhood of $f(z)$. Then $f^{-1}(N)$ is closed in $\Phi_{0}(X)$ and contains a neighbourhood $U\setminus E$ of $z$. By (1) and (3) the closure of $U\setminus E$ contains $U$, and so $f(U)\subseteq N$. As the closed neighbourhoods of $f(z)$ form a neighbourhood base, $f$ is continuous at $z$ in the coarser topology. For the clopen sets, consider functions to a discrete space with two points.

If $X$ is totally disconnected and nonempty, then the apex is a [dispersion point](../theorems/finite-blade-fan-dispersion.md) of $\Phi_{0}(X)$, while $K$ contains an arc for each blade. The space $\Phi_{0}(X)$ is [first countable, countably tight or separable](../theorems/finite-blade-fan-bases.md) if and only if $X$ has the same property, where for the first two $X$ is assumed to be T₁. The [countable blade fan](countable-blade-fan.md) and the [layered blade fan](layered-blade-fan.md) use larger ideals.
