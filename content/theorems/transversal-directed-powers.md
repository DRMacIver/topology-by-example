---
name: 'Both transversal dichotomies on countable powers of a space on branches'
kind: general
concerns:
  properties: [alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy, countably-infinite]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.Reduction.Branches.countable_powers
---
## Statement

Let $|I|<\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md).
For each $i\in I$ fix a topology $\tau_i$ on $\mathbb N$ and an
injection $e_i$ of $\mathbb N$ into the positive integers, with
the ranges pairwise almost disjoint. Fix $a\in\mathbb N$. Let
$Z$ be the [space on these branches](transversal-groupwise-branches.md)
in which $e_i[A]$ is prescribed to converge to $0$ whenever
$A\to_{\tau_i}a$.

If [$\alpha_3$](../properties/alpha-3.md) and the
[unrestricted full dichotomy](transversal-overlap.md) hold at $a$
in every $\tau_i$, then for every countable $K$ the power $Z^K$
satisfies the unrestricted full dichotomy and the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

*The unrestricted full dichotomy.* It
[passes from the branches to $Z$](transversal-groupwise-assembly.md)
under the bound on $|I|$. It is
[preserved by countable products](transversal-small-overlap.md).

*The partial dichotomy.* Fix $x\in Z^K$. The
[cover by subspaces on finitely many branches](transversal-directed-branches.md)
at each $x_k$ gives fewer than $\mathfrak b$ subspaces with
$\alpha_3$ containing $x_k$. They form a directed family by
inclusion and every countable set converging to $x_k$ lies in a
member. Thus the [countable product criterion](transversal-directed-cover.md)
gives the partial dichotomy at $x$. $\blacksquare$
