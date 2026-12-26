---
name: 'Circle handle blow-ups with torsion in the fundamental group and homology'
family: circle-handle-blow-ups
hypothesis: [other, torsion, has-torsion]
hypothesis_phrase: '$P=D\times I$, $D\times W$ or $L\times I$'
order: 4
witness: {k: TopologyByExample.BlowUp.Examples.Model.suspendedIcosahedral, r: '0'}
witness_proofs:
  other: by decide
  torsion: by decide
  has-torsion: by decide
example: 'the circle handle blow-up from $|D\times I|$ at parameter zero'
example_name: 'the circle handle blow-up from $|D\times I|$'
construction: base
forms:
  subject: 'a circle handle blow-up with torsion in the fundamental group and homology'
---
## Definition

Take one of the product orders $D\times I$, $D\times W$ or
$L\times I$ in the [blow-up after adding a circle handle](../../families/circle-handle-blow-ups/index.md).
These use the same orders as the [ordinary blow-ups](../../families/order-complex-blow-ups/index.md).

## Description

The [fundamental group](../../families/circle-handle-blow-ups/values/torsion.md)
and [integral homology](../../families/circle-handle-blow-ups/values/has-torsion.md)
both have torsion. The circle handle contributes an
[infinite cyclic summand in degree one](../../families/circle-handle-blow-ups/results/first-homology.md).
