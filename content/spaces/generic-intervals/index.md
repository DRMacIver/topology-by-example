---
name: Rational interval levels over the real line with a generic point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GenericIntervals.Space
  module: TopologyByExample.Spaces.GenericIntervals
forms:
  subject: the space of rational interval levels over the real line with a generic point
---
## Definition

For each pair of rationals $a<b$ take a level of points
$(x,(a,b))$ with $x\in\mathbb R$. Adjoin an isolated point $*$.
For an open set $A\subseteq\mathbb R$ and a rational $r$ put
$$
T(A,r)=\{*\}\cup\{(y,(c,d)):y\in A,\ r<c\}.
$$
At $z=(x,(a,b))$ take the basic neighbourhoods
$$
\{z\}\cup T(A,r),\qquad x\in A,\quad r<b.
$$
Intersecting the horizontal sets and taking the larger of two
thresholds gives a common refinement. The tail $T(A,r)$ itself
is open, since every point $(y,(c,d))$ in it satisfies $r<c<d$.

## Description

The single [isolated point](dense-isolated-points.md) belongs to
every nonempty open set. Each level is [discrete](sigma-discrete.md)
as a subspace. Nevertheless, any neighbourhood of a point on one level
contains [uncountably many points](locally-countable.md) of another.

The space is [first countable](first-countable.md) and
[core-compact](core-compact.md). All its
[compact subsets are countable](compact-sets-countable.md), which
[rules out local σ-compactness](../../theorems/locally-sigma-compact-compact-sets-countable-imply-locally-countable.md).
A σ-locally finite network is impossible too. Core compactness gives
[Lindelöf neighbourhoods](../../theorems/core-compact-implies-locally-lindelof.md),
so such a network would give
[local countable networks](../../theorems/locally-lindelof-sigma-locally-finite-network-imply-locally-countable-network.md)
and hence, by σ-discreteness,
[local countability](../../theorems/sigma-discrete-locally-countable-network-imply-locally-countable.md).

There are [no closed points](has-closed-point.md), so the space is
[limit point compact](../../theorems/not-has-closed-point-implies-limit-point-compact.md).
Since it is [$T_D$](t-d.md) and thus [$T_0$](../../theorems/t-d-implies-t0.md),
and σ-discreteness gives
[countable dimension](../../theorems/sigma-discrete-implies-countable-dimensional.md),
[countable metacompactness would force a closed point](../../theorems/t0-countably-metacompact-countable-dimensional-closed-point.md).
