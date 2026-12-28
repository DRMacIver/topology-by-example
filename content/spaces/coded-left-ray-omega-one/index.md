---
name: A left-ray refinement of a set of reals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CodedLeftRay.Space
  module: TopologyByExample.Spaces.CodedLeftRay
forms:
  subject: the left-ray refinement of a set of reals
---
## Definition

Fix an injection $q:\omega_1\to\mathbb R$, possible since
$\aleph_1\le\mathfrak c$. On the set of countable ordinals take
as basic neighbourhoods of $\alpha$ the sets
$$
[0,\alpha]\cap q^{-1}(V),
$$
where $V$ is a real open neighbourhood of $q(\alpha)$. Intersections
at $\alpha$ correspond to intersections of the real neighbourhoods.
If $\beta$ belongs to such a set, using the same $V$ and the shorter
segment $[0,\beta]$ gives a basic neighbourhood of $\beta$ inside it.

## Description

The space is [submetrizable](submetrizable.md),
[locally countable](locally-countable.md) and
[hereditarily separable](hereditarily-separable.md).
Its [uncountable size](cardinality-aleph-one.md) and local countability
[rule out Lindelöfness](../../theorems/locally-countable-lindelof-implies-countable.md).
Thus it [fails to be a D-space](../../theorems/hereditarily-separable-van-douwen-d-space-implies-lindelof.md).
It also fails to be [submetacompact](../../theorems/countable-spread-submetacompact-implies-lindelof.md),
since hereditary separability gives
[countable spread](../../theorems/hereditarily-separable-implies-countable-spread.md).

If [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md)
and [CH](../../axioms/ch.md) fails, the space is
[smaller than the continuum](../../theorems/not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md)
and hence a [Q-space](../../theorems/p-eq-c-submetrizable-small-imply-every-subset-gdelta.md).
Yet [every zero-dimensional subspace is countable](countable-dimensional.md).
