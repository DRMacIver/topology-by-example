---
name: Ordinal fibres over the Katětov extension of the Golomb space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GolombFibres.Ordinal
  module: TopologyByExample.Spaces.GolombFibres
forms:
  subject: the space of ordinal fibres over the Katětov extension of the Golomb space
---
## Definition

Let $X$ be the [Katětov extension](../../operators/katetov-extension.md)
of the [Golomb space](../golomb-space/index.md), and $U$ the set of
positive integers congruent to $1$ modulo $3$ in its original copy.

Take the [ordinal space with two poles](../seq-compact-non-urysohn-hausdorff/index.md)
$Y$. Write $p$ for the new point of its
[open extension](../../operators/open-extension.md) $Y^{\triangledown}$.
Give
$$
(U\times Y)\cup((X\setminus U)\times\{p\})
$$
the subspace topology from $X\times Y^{\triangledown}$.

## Description

The space is [superconnected](superconnected.md) and [H-closed](h-closed.md).
The [compact-open topology on its homeomorphism group](compact-open-homeo-group.md)
fails to make it a topological group.
