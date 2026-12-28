---
name: The right-ray refinement without its top point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.UntippedRightRays.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.UntippedRightRays.nontrivial}
lean:
  type: TopologyByExample.UntippedRightRays.Space
  module: TopologyByExample.Spaces.UntippedRightRays
forms:
  subject: the right-ray refinement without its top point
---
## Definition

Delete $p$ from the [right-ray refinement of a set of reals](../coded-right-ray-omega-one/index.md)
and use the subspace topology. With the same injection
$q:\omega_1\to\mathbb R$, basic open sets are
$$
([\alpha,\omega_1)\setminus\{p\})\cap q^{-1}(V)
$$
for countable ordinals $\alpha$ and real open sets $V$.

## Description

There is a [point-countable base](point-countable-base.md), but the space
is [not semimetrizable](semimetrizable.md) and is
[not countable-dimensional](countable-dimensional.md).
It is [submetrizable](submetrizable.md) and has
[cardinality $\aleph_1$](cardinality-aleph-one.md).
Thus if [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md)
and [CH](../../axioms/ch.md) fails, it is
[smaller than the continuum](../../theorems/not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md)
and therefore a [Q-space](../../theorems/p-eq-c-submetrizable-small-imply-every-subset-gdelta.md).
