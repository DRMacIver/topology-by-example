---
name: 'Circle handle blow-ups with nonabelian torsion-free group and homology torsion'
family: circle-handle-blow-ups
hypothesis: [other, free, has-torsion]
hypothesis_phrase: '$P=D\times H$ or $P=L$'
order: 5
witness: {k: TopologyByExample.BlowUp.Examples.Model.suspendedHigman, r: '0'}
witness_proofs:
  other: by decide
  free: by decide
  has-torsion: by decide
example: 'the circle handle blow-up from $|D\times H|$ at parameter zero'
example_name: 'the circle handle blow-up from $|D\times H|$'
construction: base
forms:
  subject: 'a circle handle blow-up with nonabelian torsion-free group and homology torsion'
---
## Definition

Take $P=D\times H$ or $P=L$ in the
[blow-up after adding a circle handle](../../families/circle-handle-blow-ups/index.md).
The first choice uses the product of the orders for the
suspended projective plane and the Higman complex. The second
uses the order for the [Klein bottle attachment](../../families/torsion-prisms/index.md).

## Description

The fundamental group is
[nonabelian](../../families/circle-handle-blow-ups/values/nonabelian.md)
and [torsion free](../../families/circle-handle-blow-ups/values/free.md).
The [integral homology has torsion](../../families/circle-handle-blow-ups/values/has-torsion.md)
and has an [infinite cyclic summand in degree one](../../families/circle-handle-blow-ups/results/first-homology.md).
