---
name: An R₁ space with a compact neighbourhood is of second category
kind: implication
hypotheses: [r1, ~nowhere-locally-compact]
conclusion: second-category
status: lean
lean: TopologyByExample.secondCategory_of_r1_compactNeighbourhood
---
## Statement

Every [R₁](../properties/r1.md) space in which
[some point has a compact neighbourhood](../properties/nowhere-locally-compact.md)
is [of second category](../properties/second-category.md).

## Proof

Take a compact subset $K$ with nonempty interior in $X$. The subspace
$K$ inherits R₁, since points distinguishable in $K$ are distinguishable
in $X$. Thus $K$ is
[completely regular](weakly-locally-compact-r1-implies-completely-regular.md)
and hence [regular](completely-regular-implies-regular.md).

Let $D_0,D_1,\ldots$ be dense open subsets of $X$ and put
$U_0=\operatorname{int}_X K$. Given a nonempty open set $U_n$ of $X$
inside $K$, use regularity in $K$ to choose a nonempty relatively open
set $U_{n+1}$ whose closure in $K$ lies in $U_n\cap D_n$. This is
possible because $U_n\cap D_n$ is nonempty. Since $U_{n+1}$ lies in
$\operatorname{int}_X K$, it too is open in $X$.

The closures in $K$ form a decreasing sequence of nonempty closed
sets, so compactness gives a common point. It belongs to every $D_n$.
If $X$ were meagre, the complements of the closures of a countable
nowhere dense cover would be dense open sets with empty intersection.
$\blacksquare$
