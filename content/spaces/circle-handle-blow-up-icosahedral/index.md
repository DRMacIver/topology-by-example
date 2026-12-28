---
name: 'Circle handle blow-ups from one or two acyclic binary icosahedral complexes'
family: circle-handle-blow-ups
hypothesis: [other, torsion, integral]
hypothesis_phrase: '$P=I$ or $P=W$'
order: 2
witness: {k: TopologyByExample.BlowUp.Examples.Model.icosahedral, r: '0'}
witness_proofs:
  other: by decide
  torsion: by decide
  integral: by decide
example: 'the circle handle blow-up from $|I|$ at parameter zero'
example_name: 'the circle handle blow-up from $|I|$'
construction: base
forms:
  subject: 'a circle handle blow-up from one or two acyclic binary icosahedral complexes'
---
## Definition

Take $P=I$ or $P=W$ in the
[blow-up after adding a circle handle](../../families/circle-handle-blow-ups/index.md).
In the first case $|P|$ is the
[acyclic binary icosahedral complex](../poincare-homology-sphere-minus-open-ball/index.md)
and in the second it is the [wedge of two copies](../wedge-two-acyclic-icosahedral-complexes/index.md).

## Description

The [fundamental group is nonabelian](../../families/circle-handle-blow-ups/values/nonabelian.md)
and [has torsion](../../families/circle-handle-blow-ups/values/torsion.md),
while the [integral homology is torsion free](../../families/circle-handle-blow-ups/values/integral.md).
The [first homology group](../../families/circle-handle-blow-ups/results/first-homology.md)
is infinite cyclic, since $|P|$ is acyclic.
