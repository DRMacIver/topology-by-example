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

The space $X$ is a retract of $L(X)$ under the projection, and retracts of well-filtered spaces are well-filtered.

Conversely, suppose $X$ is well-filtered. Let $\mathcal K$ be a nonempty family of compact saturated sets, directed by reverse
inclusion, and let $U$ be an open set containing $\bigcap\mathcal K$. Since $X$ is closed, the traces $K\cap X$ are compact.
They are saturated in $X$ and their intersection lies in $U\cap X$. So $K\cap X\subseteq U$ for some $K\in\mathcal K$. The set
$K\setminus U$ is a closed subset of $K$ consisting of isolated points, so it is compact and discrete, and therefore
finite. Each of its points lies outside $U$ and so outside some member of $\mathcal K$. By directedness some
$L\in\mathcal K$ is contained in $K$ and misses all of them. Then $L\subseteq U$. $\blacksquare$
