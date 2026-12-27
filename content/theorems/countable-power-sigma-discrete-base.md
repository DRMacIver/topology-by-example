---
name: 'Countable powers and σ-discrete bases'
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-discrete-base
status: lean
lean: TopologyByExample.SigmaDiscreteBase.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [σ-discrete base](../properties/sigma-discrete-base.md) if and only if $X$ does.

## Proof

Use the base of cylinders whose finitely many restricted coordinates
carry basic open sets. Fix a finite support and a family index
at each coordinate in the support. At a point choose in each of the specified
coordinates a neighbourhood meeting at most one member of its
specified family. The resulting product neighbourhood meets at
most one cylinder in that family.
There are countably many choices of support and indices.

Conversely the constant sequences give a
[subspace](subspace-basis-multiplicity.md) homeomorphic to $X$. $\blacksquare$
