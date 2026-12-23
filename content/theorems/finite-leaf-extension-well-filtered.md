---
name: Well-filtered private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.FiniteLeafExtension.wellFilteredSpace_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is [well-filtered](../properties/well-filtered.md) if and only if $X$ is.

## Proof

Let $\pi:L(X)\to X$ be the projection, which is continuous and fixes $X$. Suppose that $L(X)$ is well-filtered. Let
$\mathcal K$ be a filtered family of compact saturated subsets of $X$, and let $U\subseteq X$ be an open set containing
$\bigcap\mathcal K$. For $K\in\mathcal K$ let $K^*$ be the intersection of all open subsets of $L(X)$ containing $K$.
This set is saturated, and it is compact, because finitely many open sets that cover $K$ also cover $K^*$. The set
$\pi^{-1}(K)$ is saturated and contains $K$, so $K^*\subseteq\pi^{-1}(K)$. Hence the sets $K^*$ form a filtered family
with intersection contained in $\pi^{-1}(U)$. So $K^*\subseteq\pi^{-1}(U)$ for some $K\in\mathcal K$, and then
$K\subseteq U$.

Conversely, suppose $X$ is well-filtered. Let $\mathcal K$ be a nonempty family of compact saturated sets, directed by reverse
inclusion, and let $U$ be an open set containing $\bigcap\mathcal K$. Since $X$ is closed, the traces $K\cap X$ are compact.
They are saturated in $X$ and their intersection lies in $U\cap X$. So $K\cap X\subseteq U$ for some $K\in\mathcal K$. The set
$K\setminus U$ is a closed subset of $K$ consisting of isolated points, so it is compact and discrete, and therefore
finite. Each of its points lies outside $U$ and so outside some member of $\mathcal K$. By directedness some
$L\in\mathcal K$ is contained in $K$ and misses all of them. Then $L\subseteq U$. $\blacksquare$
