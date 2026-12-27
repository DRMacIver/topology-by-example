---
name: 'Countable powers and σ-locally countable bases'
kind: transfer
operator: countable-power
rule: iff-all
property: sigma-locally-countable-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has a [σ-locally countable base](../properties/sigma-locally-countable-base.md) if and only if $X$ does.

## Proof

Use the base of cylinders whose finitely many restricted coordinates
carry basic open sets. Fix a finite support and a family index
at each coordinate in the support. At a given point take a neighbourhood in
each specified coordinate meeting at most countably many members
of the corresponding family. Their product, with no restrictions on
other coordinates, meets only countably many cylinders of this family.
There are countably many choices of support and indices.

Conversely the constant sequences give a
[subspace](subspace-basis-multiplicity.md) homeomorphic to $X$. $\blacksquare$
