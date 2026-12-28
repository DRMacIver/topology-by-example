---
name: Golomb space with rational fibres
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GolombFibres.Rational
  module: TopologyByExample.Spaces.GolombFibres
forms:
  subject: the Golomb space with rational fibres
---
## Definition

In the [Golomb space](../golomb-space/index.md) $G$ let $U$ consist
of the positive integers congruent to $1$ modulo $3$. Write $p$ for
the new point of the [open extension](../../operators/open-extension.md)
$\mathbb Q^{\triangledown}$ of the [rationals](../rationals/index.md). Take
$$
(U\times\mathbb Q)\cup((G\setminus U)\times\{p\})
$$
with the subspace topology from $G\times\mathbb Q^{\triangledown}$.

## Description

This [countable](countable.md), [first countable](first-countable.md)
[Hausdorff](t2.md) space is [superconnected](superconnected.md).
The [compact-open topology on its homeomorphism group](compact-open-homeo-group.md)
fails to make it a topological group.
