---
name: 'Circle handle blow-up from the suspended projective plane'
family: circle-handle-blow-ups
hypothesis: [suspension, free, has-torsion]
hypothesis_phrase: '$P=D$'
order: 1
witness: {k: TopologyByExample.BlowUp.Examples.Model.suspension, r: '0'}
witness_proofs:
  suspension: by decide
  free: by decide
  has-torsion: by decide
example: 'the circle handle blow-up from $|D|$ at parameter zero'
example_name: 'the circle handle blow-up from $|D|$'
construction: base
forms:
  subject: 'a circle handle blow-up from the suspended projective plane'
---
## Definition

Take $P=D$ in the [blow-up after adding a circle handle](../../families/circle-handle-blow-ups/index.md).
Here $|D|$ is the suspension of the real projective plane.

## Description

The [fundamental group is infinite cyclic](../../families/circle-handle-blow-ups/values/abelian.md),
while the [integral homology has torsion](../../families/circle-handle-blow-ups/values/has-torsion.md).
Every [homeomorphism fixes a point](../../families/circle-handle-blow-ups/values/homeomorphism-fixed.md)
and a circle retract supplies a
[continuous map without fixed points](../../families/circle-handle-blow-ups/values/no-fixed.md).
