---
name: Chain extension
arity: 1
lean: TopologyByExample.ChainExtension {arg1}
notation: 'C({arg1})'
phrase: the chain extension of {arg1}
---
## Definition

Let $X$ be a nonempty [separable](../properties/separable.md) space.
Choose a sequence $(d_n)_{n\ge 0}$ with dense range in $X$, allowing
repetitions. If $X$ is countable, choose it so that every point of $X$
occurs. The **chain extension** $C(X)$ adjoins to $X$ pairwise disjoint
chains
$$
C_n=\{(n,0),(n,1),\ldots,(n,2n)\},
$$
ordered by their second coordinate. A set $U$ is open if

* $U\cap X$ is open in $X$,
* $U\cap C_n$ is upward closed in $C_n$ for every $n$, and
* $d_n\in U$ implies $C_n\subseteq U$.

These conditions are preserved by arbitrary unions and finite
intersections. If $X$ is empty or is not separable, put $C(X)=X$.

## Notes

Let $X$ be nonempty and separable. The complement of $X$ is the union of
the open chains $C_n$, so $X$ is a closed subspace. The *collapse*
$r\colon C(X)\to X$, which fixes $X$ and sends $C_n$ to $d_n$, is continuous. An open set containing $r(z)$ also contains
$z$, so every point $z$ specialises to $r(z)$.

The least open neighbourhood of $(n,i)$ is the final segment
$\{(n,j):j\ge i\}$. In particular the top $(n,2n)$ of each chain is
isolated.

The sizes of the chains [force rigidity](../theorems/chain-extension-rigid.md)
when $X$ is separable and Hausdorff, or is a countable $T_0$ space. The map $r$ is a
[homotopy equivalence](../theorems/chain-extension-homotopy.md).
