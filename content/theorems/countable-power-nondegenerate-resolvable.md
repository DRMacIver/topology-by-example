---
name: 'Countable powers of nondegenerate spaces are resolvable'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.nondegenerate, result.resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.countablePower
---
## Statement

For a [nondegenerate](../properties/nondegenerate.md) space $X$, the
[countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[resolvable](../properties/resolvable.md).

## Proof

For any $a\in X$, sequences eventually constant with value $a$ form
a dense set. Indeed, a basic open set constrains only finitely many
coordinates, leaving all later coordinates free. Two distinct values
of $a$ give disjoint dense sets. $\blacksquare$
