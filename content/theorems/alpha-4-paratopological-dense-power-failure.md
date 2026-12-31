---
name: 'A countable Fréchet paratopological group with no dense sequential subspace in its square'
kind: general
concerns:
  properties: [countable, t1, regular, zero-dimensional, homogeneous, has-isolated-point, frechet-urysohn, alpha-3, alpha-4, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.leading_zfc
---
## Statement

There is a [countable](../properties/countable.md)
[regular](../properties/regular.md) [$T_1$](../properties/t1.md)
[zero-dimensional](../properties/zero-dimensional.md)
[homogeneous](../properties/homogeneous.md) space $G$ without
[isolated points](../properties/has-isolated-point.md) carrying an
abelian group operation with continuous addition and discontinuous
inversion.

The space $G$ and every dense subspace of $G$ are
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and have
[$\alpha_4$](../properties/alpha-4.md) but fail
[$\alpha_3$](../properties/alpha-3.md). The square $G^2$ and the
countable power $G^{\mathbb N}$ both fail $\alpha_4$ and
[sequentiality](../properties/sequential.md). In fact, for every
countable $I$ with at least two elements, **no dense subspace**
of $G^I$ has either property.

## Proof

Use the [ZFC pair of test systems](alpha-4-incompatible-labelled-tests.md)
to form a [matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md)
$X$. It is countable, $T_1$ and Fréchet–Urysohn, has $\alpha_4$
and fails $\alpha_3$. Its corner $r$ is the only nonisolated point.

Enumerate the other points of $X$ and form the
[leading-index group](../families/leading-index-groups/index.md)
$G$. It is countable, $T_1$, homogeneous and has a clopen base,
so it is regular. It has [continuous addition](../families/leading-index-groups/results/addition.md)
but [no isolated point](../families/leading-index-groups/results/no-isolated.md)
and [discontinuous inversion](../families/leading-index-groups/results/inversion.md).
It inherits the [Fréchet–Urysohn property](../families/leading-index-groups/values/frechet-urysohn.md)
from $X$, and this property passes to every subspace.
Its [two $\alpha$-values](../families/leading-index-groups/results/alpha.md)
agree with those of $X$ on every dense subspace. In fact the label
space itself occurs as a
[retract through each point](leading-index-dense-sections.md)
of each dense subspace.

For countable $I$ with at least two elements, every dense subspace
of $G^I$ has the [paired cells as a retract](leading-index-paired-cell-retraction.md).
These cells [fail $\alpha_4$](paired-matrix-diagonal-alpha-four.md)
and [are not sequential](paired-matrix-diagonal-nonsequential.md).
The first failure transfers since
[$\alpha_4$ passes to subspaces](alpha-properties-hereditary.md).
The second transfers because a continuous retraction is a quotient
map and quotient images of sequential spaces are sequential.
$\blacksquare$
