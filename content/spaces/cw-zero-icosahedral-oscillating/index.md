---
name: 'Four-square wedge with the acyclic binary icosahedral complex and an oscillating cylinder'
family: cw-zero-extension
hypothesis: [other, finite, torsion, acyclic, no-suspension, oscillating]
hypothesis_phrase: '$X=F$, $Y=K$ and the cylinder is attached'
order: 6
witness: {m: TopologyByExample.CWZeroExtension.Model.icosahedral, s: 'false', o: 'false'}
witness_proofs:
  other: by decide
  finite: by decide
  torsion: by decide
  acyclic: by decide
  no-suspension: by decide
  oscillating: by decide
example: 'the wedge $F\vee K\vee C$'
example_name: 'the wedge $F\vee K\vee C$'
construction: base
forms:
  subject: 'the four-square wedge with the acyclic binary icosahedral complex and an oscillating cylinder'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F$ and $Y=K$. Attach the cylinder at the common vertex
to obtain $F\vee K\vee C$.

## Description

The [fundamental group has order 120](../../families/cw-zero-extension/values/finite.md)
but [first integral homology vanishes](../../families/cw-zero-extension/values/first.md).
The integral homology is [torsion-free](../../families/cw-zero-extension/values/free.md).
The cylinder introduces [infinitely many homeomorphism orbits](../../families/cw-zero-extension/values/infinite-orbits.md).
