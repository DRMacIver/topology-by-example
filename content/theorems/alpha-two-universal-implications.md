---
name: The two universal implications from $\alpha_2$ to stronger properties
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2]
status: lean
lean: TopologyByExample.Alpha.two_one_iff_two_half
---
## Statement

Every [$\alpha_2$](../properties/alpha-2.md) space is
[$\alpha_1$](../properties/alpha-1.md) if and only if every
$\alpha_2$ space is [$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

*From $\alpha_1$ to $\alpha_{1.5}$.* This follows from the
[implication between the two properties](alpha-1-implies-alpha-1-5.md).

*From the second universal assertion to the first.* Suppose every
$\alpha_2$ space is $\alpha_{1.5}$ and let $X$ be an $\alpha_2$ space.
Take $\mathbb N$ with the indiscrete topology. Write
$\pi:X\times\mathbb N\to X$ for the projection. Every open set
in this product has the form $\pi^{-1}(U)$ for $U$ open in $X$.

First the product is $\alpha_2$. Let $S_i$ be countably infinite
sets converging to $(x,k)$. Where $\pi(S_i)$ is finite, keep the
points of $S_i$ in infinite fibres of $\pi|_{S_i}$. These include
all but finitely many points of $S_i$. Each belongs to every
neighbourhood of $(x,k)$, since a neighbourhood omitting one such
point would omit the whole infinite fibre.

If any infinite projections remain, list them in a sequence, using
repetitions if necessary. These projections converge to $x$.
Choose a countably infinite set $D$ converging to $x$ and meeting
each of them infinitely. For the corresponding indices $i$, select
infinitely many points of $D\cap\pi(S_i)$, all distinct even between
different indices. This is possible by visiting each index infinitely
often and avoiding the finitely many previous choices at each step.
Lift each selected point to one point of $S_i$. Since the lifted
points have distinct projections in $D$, all but finitely many belong
to each neighbourhood of $(x,k)$. Together with the points kept
from the sets with finite projection, they give the required
amalgamation.

By hypothesis the product is therefore $\alpha_{1.5}$. Now take any
countably infinite sets $R_i$ converging to $x$ in $X$. The sets
$$
T_n=\left(\bigcup_{i\le n} R_i\right)\times\{n\}
$$
are pairwise disjoint and converge individually to $(x,0)$.
Choose a countably infinite $A\subseteq\bigcup_n T_n$ converging
to $(x,0)$ and containing all but finitely many points of $T_n$
for infinitely many $n$. For each $i$ one such $n$ is at least $i$,
so $\pi(A)$ contains all but finitely many points of $R_i$. Thus
$\pi(A)$ is countably infinite, converges to $x$ and witnesses
$\alpha_1$. $\blacksquare$
