---
name: Essential loops in a two-point extension at $\aleph_1$
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.cardinality-aleph-one, ~arg1.t1, arg1.discrete, ~result.semilocally-simply-connected]
axioms: ['~interval-aleph-one-closed-partition']
status: lean
lean: TopologyByExample.TwoOpenPoints.not_semiSimple_of_not_partition
lean_proof: >-
  fun hc ht hs => Classical.byContradiction fun h =>
    @TopologyByExample.TwoOpenPoints.not_semiSimple_of_not_partition X _ ht a1 hc h hs
---
## Statement

Suppose [$[0,1]$ has no partition into $\aleph_1$ nonempty closed sets](../axioms/interval-aleph-one-closed-partition.md).
If $X$ is a nondiscrete [$T_1$](../properties/t1.md) space of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), its
[extension by two isolated points](../operators/two-open-points.md)
is not [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The [compact partition number](compact-partition-number.md) is
uncountable and, by the [interval criterion](compact-partition-number-aleph-one.md),
different from $\aleph_1$. Thus the space is small enough for the
[essential loop obstruction](two-open-points-small-partition-obstruction.md).
$\blacksquare$
