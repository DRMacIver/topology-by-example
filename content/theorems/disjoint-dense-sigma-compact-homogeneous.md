---
name: Disjoint dense sets in uncountable σ-compact homogeneous spaces
kind: general
concerns: {properties: [countable, sigma-compact, homogeneous]}
status: lean
lean: TopologyByExample.disjoint_dense_of_sigmaCompact_homogeneous
---
## Statement

Every uncountable [$\sigma$-compact](../properties/sigma-compact.md)
[homogeneous](../properties/homogeneous.md) space $X$ has two disjoint
dense subsets.

## Proof

We adapt the [colouring argument for compact spaces](disjoint-dense-compact-homogeneous.md)
to build two dense sets in stages.

*Colouring over a compact set.* Let $K\subseteq X$ be compact of infinite
cardinality $\lambda$, and let $T\subseteq X$ have at most $\lambda$ points.
Suppose fewer than $\lambda$ points of $X$ have already been coloured.
We can colour at most $\lambda$ further points red or blue so that each point
of $T$ lies in the closure of each new colour class.

Indeed, for each $i=(x,y)\in K\times T$ choose a homeomorphism $e_i$ of $X$
onto itself taking $x$ to $y$. As in the compact case, for each finite
$F\subseteq K\times T$ and each colour, choose a point $z\in K$ for which
all $e_i(z)$, $i\in F$, are still uncoloured and give them that colour.
There are at most $\lambda$ requirements. Processing them in order type at
most the initial ordinal of cardinality $\lambda$ leaves fewer than
$\lambda$ points forbidden at each choice. For either new colour class $A$,
the closed subsets $K\cap e_i^{-1}(\overline A)$ of $K$ have the finite
intersection property, so they contain a common point $x$. For each
$y\in T$, this gives $y=e_{(x,y)}(x)\in\overline A$.

*Covering $X$.* If some compact $K$ has cardinality $|X|$, take $T=X$.
Otherwise write $X$ as a countable union of compact sets $T_n$.
For every infinite cardinal $\mu<|X|$ some compact subset has cardinality
greater than $\mu$, since otherwise the union of the $T_n$ would have
cardinality at most $\mu$. At step $n$, choose such a compact set $K$ with
cardinality greater than $\aleph_0$, than $|T_n|$ and than the number of points
coloured so far. This is possible since $X$ is uncountable and each of the
finitely many earlier steps coloured fewer than $|X|$ points.
Apply the preceding construction with $T=T_n$. The final colour classes are
disjoint and the closure of each contains every $T_n$. $\blacksquare$
