---
name: 'Countable powers and σ-disjoint bases'
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-disjoint-base
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [σ-disjoint base](../properties/sigma-disjoint-base.md) if and only if $X$ does.

## Proof

Use the base of cylinders whose finitely many restricted coordinates
carry basic open sets. Fix a finite support and a family index
at each coordinate in the support. Two distinct nonempty cylinders
in this family have disjoint sides in some specified coordinate,
so the family is disjoint.
There are countably many choices of support and indices.

Conversely the constant sequences give a
[subspace](subspace-basis-multiplicity.md) homeomorphic to $X$. $\blacksquare$
