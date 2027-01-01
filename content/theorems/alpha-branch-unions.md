---
name: 'Unions of branch label sets preserving $\alpha_1$, $\alpha_2$ and the $\lambda^\prime$ property'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, pseudonormal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.two_union
---
## Statement

Write $K(T)$ for the compactified
[branch Ψ-space](alpha-branch-classification.md) of $T\subseteq 2^{\mathbb N}$.
Let $T=\bigcup_{i\in I} T_i$ with $|I|$ below the
[bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$.
Suppose fewer than the [tower number](../axioms/tower-number-aleph-one.md)
$\mathfrak t$ of the $T_i$ fail to be
[$\lambda$-sets](psi-branches-pseudonormal.md).
If every $K(T_i)$ has [$\alpha_2$](../properties/alpha-2.md),
then so does $K(T)$.

## Proof

*Fewer than $\mathfrak t$ pieces.* On the countable tree,
convergence to infinity means meeting each listed branch in a
finite set, by the
[Ψ-space correspondence](compact-psi-alpha-correspondence.md).
Thus convergence for $T$ is joint convergence for all $T_i$.
For $|I|<\mathfrak t$ it suffices to apply the
[common refinement result](alpha-common-refinements.md), since
[$\mathfrak t\le\mathfrak h\le\mathfrak b$](alpha-product-cardinal-bounds.md).

*Combining $\lambda'$-sets.* We show that a union of fewer than
$\mathfrak b$ many [$\lambda'$-sets](alpha-branch-lambda.md)
is a $\lambda'$-set. Suppose all the $T_i$ are $\lambda'$-sets
and let $C$ be a countable subset of Cantor space. For $C$ empty
take the empty $G_\delta$. Otherwise enumerate $C$ as $(c_n)$,
repeating each point infinitely often. For each $i$ take
decreasing open sets $U_{in}$ containing $C$ whose intersection
misses $T_i\setminus C$. Choose $b_i(n)$ so that the cylinder of
length $b_i(n)$ about $c_n$ lies in $U_{in}$. A single function
$g$ eventually bounds every $b_i$. Then
$$
 \bigcap_m\bigcup_{n\ge m}
 [c_n\mathbin{\upharpoonright}g(n)]
$$
contains $C$. For each $i$ a point in $T_i\setminus C$ misses all
sufficiently late $U_{in}$ and therefore misses the displayed
$G_\delta$. This proves the $\lambda'$ assertion.

*The general case.* By the
[punctured pseudonormality criterion](alpha-branch-lambda.md),
every $T_i$ which is a $\lambda$-set is a $\lambda'$-set. Combine
them into one $\lambda'$-set by the preceding argument. Its
compactified branches have $\alpha_2$ by the same criterion.
Together with the remaining pieces there are now fewer than
$\mathfrak t$ pieces. The first case applies. $\blacksquare$

## Consequences

If all $K(T_i)$ have [$\alpha_1$](../properties/alpha-1.md), so
does $K(T)$ under $|I|<\mathfrak b$ alone. Apply the
[$\alpha_1$ version of the common refinement result](alpha-common-refinements.md)
to the same convergence tests.

All three conclusions can fail at $|I|=\mathfrak b$. Take a
[third-gap set of labels](alpha-branch-normal-size.md) of size
$\mathfrak b$ with pseudonormal puncture. It is a $\lambda$-set.
Its singletons are $\lambda'$-sets and satisfy the
[Borel bound criterion](alpha-branch-borel.md). Their union fails
the branch test for $\alpha_2$, hence also the stronger
$\alpha_1$ test and the $\lambda'$ condition.
