---
name: Sum of half-cylinder remainders over finite cubes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HalfCylinderSum.Space
  module: TopologyByExample.Spaces.HalfCylinderSum
forms:
  subject: the sum of half-cylinder remainders over finite cubes
---
## Definition

Let $I=[0,1]$. For each nonnegative integer $n$ put
$$
H(I^n)=[0,\infty)\times I^n,\qquad
R(I^n)=\beta H(I^n)\setminus H(I^n),
$$
where $\beta$ denotes the
[Stone–Čech compactification](../../glossary/stone-cech-compactification.md)
and $I^0$ is a singleton. Take the disjoint union
$$
X=\coprod_{n\ge 0}R(I^n)
$$
with the topology in which a set is open exactly when its trace
on each summand is open.

## Description

The summands are [compact](../../theorems/half-cylinder-compact.md)
and [finite-dimensional](../../theorems/half-cylinder-finite-dimensional.md),
with [unbounded dimensions](../../theorems/half-cylinder-cube-dimension.md).
The sum is [countable-dimensional](countable-dimensional.md) and
[weakly infinite-dimensional](weakly-infinite-dimensional.md), yet
[has no finite dimension bound](finite-dimensional.md). It is also a
[locally compact](locally-compact.md) [Hausdorff](t2.md)
[F-space](f-space.md) with [open components](open-components.md).
