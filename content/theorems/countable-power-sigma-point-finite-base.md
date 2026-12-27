---
name: 'Countable powers and σ-point-finite bases'
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-point-finite-base
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [σ-point-finite base](../properties/sigma-point-finite-base.md) if and only if $X$ does.

## Proof

Use the base of cylinders whose finitely many restricted coordinates
carry basic open sets. Fix a finite support and a family index
at each coordinate in the support. At a point there are only finitely many
choices at each of the finitely many coordinates. Hence only
finitely many cylinders of this family contain the point.
There are countably many choices of support and indices.

Conversely the constant sequences give a
[subspace](subspace-basis-multiplicity.md) homeomorphic to $X$. $\blacksquare$
