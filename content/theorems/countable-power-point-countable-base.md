---
name: 'Countable powers and point-countable bases'
kind: transfer
operator: countable-power
rule: iff-all
property: point-countable-base
status: lean
lean: TopologyByExample.HasPointCountableBase.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [point-countable base](../properties/point-countable-base.md) if and only if $X$ does.

## Proof

Use the base of cylinders whose finitely many restricted coordinates
carry basic open sets. Fix a finite support. Through a fixed point, each
of the finitely many coordinates has only countably many choices
of basic open set. This gives at most countably many cylinders
through the point for each support.
There are countably many choices of support,
so the whole base is point-countable.

Conversely the constant sequences give a
[subspace](subspace-basis-multiplicity.md) homeomorphic to $X$. $\blacksquare$
