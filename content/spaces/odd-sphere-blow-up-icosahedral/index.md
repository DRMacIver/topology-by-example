---
name: 'Blown-up connected sum from the acyclic binary icosahedral complex'
family: odd-sphere-blow-ups
hypothesis: [other, finite, torsion, trivial, integral]
hypothesis_phrase: '$P=I$'
order: 2
witness: {k: TopologyByExample.BlowUp.Examples.Model.icosahedral, r: '0'}
witness_proofs:
  other: by decide
  finite: by decide
  torsion: by decide
  trivial: by decide
  integral: by decide
example: 'the blown-up connected sum from $|I|$ at parameter zero'
example_name: 'the blown-up connected sum from $|I|$'
construction: base
forms:
  subject: 'a blown-up connected sum from the acyclic binary icosahedral complex'
---
## Definition

Take $P=I$ in the [blown-up connected sums with a product of odd-dimensional spheres](../../families/odd-sphere-blow-ups/index.md).
The starting order is the one used for the
[blow-up around the acyclic binary icosahedral complex](../order-blow-up-icosahedral/index.md).

## Description

The fundamental group is [finite](../../families/odd-sphere-blow-ups/values/finite.md) and
[has torsion](../../families/odd-sphere-blow-ups/values/torsion.md).
The integral homology is [torsion free](../../families/odd-sphere-blow-ups/values/integral.md).
Every homeomorphism [fixes a point](../../families/odd-sphere-blow-ups/values/homeomorphism-fixed.md),
while a sphere retract gives a
[fixed-point-free continuous map](../../families/odd-sphere-blow-ups/values/no-fixed.md).
