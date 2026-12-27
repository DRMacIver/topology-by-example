---
name: 'Blown-up connected sum from the suspension of the real projective plane'
family: odd-sphere-blow-ups
hypothesis: [suspension, finite, free, trivial, has-torsion]
hypothesis_phrase: '$P=D$'
order: 1
witness: {k: TopologyByExample.BlowUp.Examples.Model.suspension, r: '0'}
witness_proofs:
  suspension: by decide
  finite: by decide
  free: by decide
  trivial: by decide
  has-torsion: by decide
example: 'the blown-up connected sum from $|D|$ at parameter zero'
example_name: 'the blown-up connected sum from $|D|$'
construction: base
forms:
  subject: 'a blown-up connected sum from the suspension of the real projective plane'
---
## Definition

Take $P=D$ in the [blown-up connected sums with a product of odd-dimensional spheres](../../families/odd-sphere-blow-ups/index.md).
The starting order is the one used for the
[blow-up around the suspension of the real projective plane](../order-blow-up-suspension/index.md).

## Description

The fundamental group is [trivial](../../families/odd-sphere-blow-ups/values/simple.md).
The integral homology [has torsion](../../families/odd-sphere-blow-ups/values/has-torsion.md).
Every homeomorphism [fixes a point](../../families/odd-sphere-blow-ups/values/homeomorphism-fixed.md),
while a sphere retract gives a
[fixed-point-free continuous map](../../families/odd-sphere-blow-ups/values/no-fixed.md).
