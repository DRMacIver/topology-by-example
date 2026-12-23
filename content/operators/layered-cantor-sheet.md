---
name: Layered Cantor sheet
arity: 1
lean: "TopologyByExample.Sheet {arg1} (ℕ → Bool) true"
notation: '\Sigma_C^{\ast}({arg1})'
phrase: the layered Cantor sheet over {arg1}
---
## Definition

Let the Cantor set $C=\{0,1\}^{\mathbb N}$ carry its usual topology. Call two points of $C$ equivalent if they differ in only finitely many coordinates. Each equivalence class is countable and dense in $C$, so there are uncountably many classes. Distribute the classes over sets $\mathcal K_0,\mathcal K_1,\dots$ such that every $\mathcal K_n$ contains uncountably many classes, and let the *level* $\ell(c)$ of $c\in C$ be the number $n$ for which the class of $c$ is in $\mathcal K_n$. Every nonempty open subset of $C$ meets every class. So it contains, for each $n$, uncountably many points of level $n$.

Let $X$ be a space. Let $\mathcal J$ be the family of all sets $E\subseteq X\times C$ for which there is an $n$ such that only countably many points $(x,p)\in E$ have $\ell(p)\ge n$. It is closed under subsets and finite unions, and it contains all countable sets.

The **layered Cantor sheet** $\Sigma_C^{\ast}(X)$ over $X$ is the set $X\times C$ with the topology whose open sets are the unions of sets $U\setminus E$, where $U$ is open in the product $X\times C$ and $E\in\mathcal J$. These sets are closed under finite intersections, because $\mathcal J$ is closed under finite unions. The topology is finer than the product topology.

## Notes

1. *If $E\in\mathcal J$, $x\in X$ and $V\subseteq C$ is open and nonempty, then $(x,p)\notin E$ for some $p\in V$.* Only countably many points of $E$ have level at least $n$, for some $n$, but $V$ contains uncountably many points $p$ of level $n$. So no member of $\mathcal J$ contains a nonempty open set of $X\times C$.
2. *Every member of $\mathcal J$ is closed and discrete in $\Sigma_C^{\ast}(X)$.* All its subsets are in $\mathcal J$ too, so they are closed.
3. *An open set $W$ of $\Sigma_C^{\ast}(X)$ has the same closure in $\Sigma_C^{\ast}(X)$ as in $X\times C$, and a closed set of $X\times C$ has the same interior in both.* Let $z$ be in the closure of $W$ in the product, and let $U\setminus E$ be a neighbourhood of $z$ as above. The open set $U$ meets $W$, so $U\cap W$ contains a set $U'\setminus E'$ with $\emptyset\ne U'\subseteq U$ open in the product and $E'\in\mathcal J$. By (1) the set $U'\setminus(E\cup E')$ is not empty, and it is contained in $W\cap(U\setminus E)$. For the second part, let $F$ be closed in the product, and let $U\setminus E\subseteq F$ with $U$ open in the product and $E\in\mathcal J$. By (1), every nonempty open subset of $U$ contains a point outside $E$. So $U$ is contained in the closure of $U\setminus E$ in the product, and hence in $F$.
4. *A function from $\Sigma_C^{\ast}(X)$ to a regular space is continuous if and only if it is continuous on $X\times C$. In particular, both spaces have the same continuous real functions and the same clopen sets.* Let $f$ be continuous on $\Sigma_C^{\ast}(X)$, and let $N$ be a closed neighbourhood of $f(z)$. Then $f^{-1}(N)$ is closed in $\Sigma_C^{\ast}(X)$ and contains a neighbourhood $U\setminus E$ of $z$. By (1) and (3) the closure of $U\setminus E$ contains $U$, and so $f(U)\subseteq N$. As the closed neighbourhoods of $f(z)$ form a neighbourhood base, $f$ is continuous at $z$ in the coarser topology. For the clopen sets, consider functions to a discrete space with two points.
5. *Let $A\subseteq X\times C$ be connected in the product, and suppose that no member of $\mathcal J$ contains a nonempty set of the form $U\cap A$ with $U$ open in the product. Then $A$ is connected in $\Sigma_C^{\ast}(X)$.* Otherwise $A$ is the union of disjoint nonempty sets $A_1$ and $A_2$ that are open in $A$ for the topology of $\Sigma_C^{\ast}(X)$. For each $a\in A_i$ there are an open set $U_a\ni a$ of the product and $E_a\in\mathcal J$ with $(U_a\cap A)\setminus E_a\subseteq A_i$. If $a\in A_1$ and $U_a$ contains a point $b\in A_2$, then $U_a\cap U_b\cap A$ is not empty, so it contains a point outside $E_a\cup E_b$. This point is in $A_1$ and in $A_2$, which is impossible. So $U_a\cap A\subseteq A_1$ for all $a\in A_1$, and $A_1$ is open in $A$ for the product topology. The same holds for $A_2$, so $A$ is not connected in the product, a contradiction.

For nonempty $X$ the space $\Sigma_C^{\ast}(X)$ is [anticompact but neither separable nor countably tight](../theorems/layered-cantor-sheet-small-sets.md). It is [not connected](../theorems/layered-cantor-sheet-connectedness.md). It is [countably metacompact](../theorems/layered-cantor-sheet-coverings.md) and [meagre in itself](../theorems/layered-cantor-sheet-category.md). The [Cantor sheet](cantor-sheet.md) is the corresponding construction with the ideal of countable sets.
