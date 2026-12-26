---
name: 'Four-square wedge with the acyclic binary icosahedral complex, a suspended real projective plane and an oscillating cylinder'
family: cw-zero-extension
hypothesis: [other, finite, torsion, acyclic, suspension, oscillating]
hypothesis_phrase: '$X=F\vee T$, $Y=K$ and the cylinder is attached'
order: 8
witness: {m: TopologyByExample.CWZeroExtension.Model.icosahedral, s: 'true', o: 'false'}
witness_proofs:
  other: by decide
  finite: by decide
  torsion: by decide
  acyclic: by decide
  suspension: by decide
  oscillating: by decide
example: 'the wedge $F\vee T\vee K\vee C$'
example_name: 'the wedge $F\vee T\vee K\vee C$'
construction: base
forms:
  subject: 'the four-square wedge with the acyclic binary icosahedral complex, a suspended real projective plane and an oscillating cylinder'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F\vee T$ and $Y=K$. Attach the cylinder at the common vertex
to obtain $F\vee T\vee K\vee C$.

## Description

The [fundamental group has order 120](../../families/cw-zero-extension/values/finite.md)
but [first integral homology vanishes](../../families/cw-zero-extension/values/first.md).
The extra suspension gives [torsion in degree two](../../families/cw-zero-extension/values/suspension-torsion.md).
The cylinder introduces [infinitely many homeomorphism orbits](../../families/cw-zero-extension/values/infinite-orbits.md).
