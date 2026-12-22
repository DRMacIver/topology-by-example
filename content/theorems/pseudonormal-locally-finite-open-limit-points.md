---
name: Limit points from locally finite open families
kind: general
concerns:
  properties: [pseudonormal, limit-point-compact]
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_finite_locallyFinite
---
## Statement

Suppose every locally finite sequence of open sets in a
[pseudonormal](../properties/pseudonormal.md) space has only finitely
many nonempty terms. Then the space is
[limit point compact](../properties/limit-point-compact.md).

## Proof

If an infinite set had no accumulation point, take a countably infinite
subset $D=\{x_n:n\in\mathbb N\}$ with the $x_n$ distinct. All subsets of
$D$ are closed. By pseudonormality choose open neighbourhoods $U_n$ of
$x_n$ whose closures miss $D\setminus\{x_n\}$. Put
$$V_n=U_n\setminus\bigcup_{i<n}\overline{U_i}.$$
These are pairwise disjoint open neighbourhoods of the $x_n$.

Separate $D$ from the complement of $\bigcup_n V_n$ by disjoint open
sets. This gives an open neighbourhood $W$ of $D$ whose closure lies
in $\bigcup_n V_n$. The sets $W\cap V_n$ are nonempty and locally
finite. Inside the union each point has a neighbourhood meeting at
most one of them, and outside the union the complement of
$\overline W$ misses them all. This contradicts the hypothesis. $\blacksquare$
