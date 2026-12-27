---
name: 'Metrizability of a subspace'
order: 15
status: lean
lean: TopologyByExample.MooreGraphs.Data.metrizable_subspace_iff
---
## Statement

A subspace $Y\subseteq X(A)$ is metrizable if and only if a
cutoff $f$ satisfies $i<f(x)$ or $j<f(y)$ for every edge
$(x,y,i,j)$ retained in $Y$ together with both its endpoints.

## Proof

*Sufficiency.* For each $n$ take the relative stars
$$
Y\cap B(x,\max\{n,f(x)\})\qquad(v_x\in Y)
$$
and the singletons of the edges in $Y$ with both levels below
$n$. This is a pairwise disjoint open family by the cutoff
test. At each vertex its own member meets no other member,
and at each edge the singleton neighbourhood meets at most
one member. Thus this family is locally finite.

These families together form a basis. The subspace is regular
and Hausdorff by the [clopen basis](../values/zero-dimensional.md)
and [Hausdorffness](../values/t2.md) of $X(A)$. The
[Nagata–Smirnov theorem](../../../theorems/regular-t0-sigma-locally-finite-base-implies-metrizable.md)
now gives a metric.

*Necessity.* In a compatible metric take disjoint balls at the
retained vertices. For two or more vertices one can use radii
less than half the distance to the other vertices, since this
set is discrete. For at most one vertex there is no restriction.
Shrink the balls to relative stars. A retained edge reaching
both cutoffs would belong to two balls. $\blacksquare$
