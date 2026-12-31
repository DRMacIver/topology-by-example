---
name: Testing $\alpha$ implications on dense subsets of countable homogeneous spaces
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t1, zero-dimensional, homogeneous, has-isolated-point, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.leading_test_iff
---
## Statement

Let $k\in\{1,2,3,4\}$ and $\ell\in\{1,1.5,2,3,4\}$.
The following are equivalent.

1. Every space with $\alpha_k$ has $\alpha_\ell$.
2. Every countable, homogeneous, zero-dimensional $T_1$
   Fréchet–Urysohn abelian group with continuous addition,
   discontinuous inversion, no isolated points and $\alpha_k$
   has a dense subspace with $\alpha_\ell$.

## Proof

The first condition gives the second by taking the whole group.

Suppose the first fails. As in the
[countable Fréchet test](alpha-countable-frechet-test.md), take the
union of the witnessing rows together with their common limit $r$.
Isolate the other points and declare a set containing $r$ open if it
contains almost all of every set originally converging to $r$.
This preserves precisely the converging sets at $r$ and gives a
countable Hausdorff Fréchet–Urysohn space $X$ with $\alpha_k$ but
without $\alpha_\ell$. The witnessing rows ensure that $r$ is
nonisolated and $X\setminus\{r\}$ is infinite.

Enumerate the latter set and take the
[leading-index group](../families/leading-index-groups/index.md).
It has all the required structural properties. In particular
[the nonisolated root](../families/leading-index-groups/results/no-isolated.md)
gives a crowded group with
[discontinuous inversion](../families/leading-index-groups/results/inversion.md).
It [inherits $\alpha_k$](../families/leading-index-groups/results/alpha.md)
since $k\ne 1.5$.

Every dense subset [contains a copy of $X$](../families/leading-index-groups/results/embedding.md).
All five properties pass to subspaces, since the selected set lies in
the union of the rows and convergence to a point of the subspace is
unchanged. Thus no dense subset has $\alpha_\ell$. $\blacksquare$
