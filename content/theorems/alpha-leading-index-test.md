---
name: Testing $\alpha$ implications on dense subsets of countable homogeneous spaces
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t1, zero-dimensional, homogeneous, has-isolated-point, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.leading_test_iff
---
## Statement

Let $P$ be one of the properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md), and let $Q$ be one of these
or [$\alpha_{1.5}$](../properties/alpha-1-5.md). The following are equivalent.

1. Every space with $P$ has $Q$.
2. Every [countable](../properties/countable.md),
   [homogeneous](../properties/homogeneous.md),
   [zero-dimensional](../properties/zero-dimensional.md)
   [$T_1$](../properties/t1.md)
   [Fréchet–Urysohn](../properties/frechet-urysohn.md) abelian group
   with continuous addition, discontinuous inversion,
   [no isolated points](../properties/has-isolated-point.md) and $P$
   has a dense subspace with $Q$.

## Proof

The first condition gives the second by taking the whole group.

Suppose the first fails. As in the
[countable Fréchet test](alpha-countable-frechet-test.md), take the
union of the witnessing rows together with their common limit $r$.
Isolate the other points and declare a set containing $r$ open if it
contains almost all of every set originally converging to $r$.
This preserves precisely the converging sets at $r$ and gives a
countable Hausdorff Fréchet–Urysohn space $X$ with $P$ but without $Q$. The witnessing rows ensure that $r$ is
nonisolated and $X\setminus\{r\}$ is infinite.

Enumerate the latter set and take the
[leading-index group](../families/leading-index-groups/index.md).
It has all the required structural properties. In particular
[the nonisolated root](../families/leading-index-groups/results/no-isolated.md)
gives a crowded group with
[discontinuous inversion](../families/leading-index-groups/results/inversion.md).
It [inherits $P$](../families/leading-index-groups/results/alpha.md) since $P$ is not $\alpha_{1.5}$.

Every dense subset [contains a copy of $X$](../families/leading-index-groups/results/embedding.md).
All five properties pass to subspaces, since the selected set lies in
the union of the rows and convergence to a point of the subspace is
unchanged. Thus no dense subset has $Q$. $\blacksquare$
