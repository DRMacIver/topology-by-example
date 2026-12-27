---
name: Submetrizable K-analytic spaces have a countable network
kind: implication
hypotheses: [submetrizable, k-analytic]
conclusion: countable-network
status: lean
lean: TopologyByExample.CompactlyAnalytic.countable_network
---
## Statement

Every [submetrizable](../properties/submetrizable.md)
[K-analytic](../properties/k-analytic.md) space has a
[countable network](../properties/countable-network.md).

## Proof

Let $(K_f)_{f\in\mathbb N^\mathbb N}$ be a compact resolution of
$X$ as in the definition of K-analyticity. Take a continuous
bijection $p$ onto a metrizable space $Y$. Since $X$ is
[Lindelöf](k-analytic-implies-lindelof.md), so is $Y$. Choose
countable bases $\mathcal A$ of Baire space and $\mathcal B$ of $Y$.
Use the countable family of sets
$$
p^{-1}[B]\cap\bigcup_{g\in A}K_g,
\qquad A\in\mathcal A,\quad B\in\mathcal B.
$$

Given an open set $U$ and $x\in U$, take $f$ with $x\in K_f$.
The compact set $p[K_f\setminus U]$ misses $p(x)$, so there is a
basic neighbourhood $B$ of $p(x)$ whose closure misses that set.
Then $U\cup p^{-1}[Y\setminus\overline B]$ is open and contains
$K_f$. By upper semicontinuity it contains $K_g$ for every $g$ in
some basic neighbourhood $A$ of $f$. The corresponding member of
the family contains $x$ and lies in $U$. $\blacksquare$
