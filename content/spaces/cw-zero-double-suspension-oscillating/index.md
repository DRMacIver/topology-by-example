---
name: 'Four-square wedge with the doubled binary icosahedral complex, a suspended real projective plane and an oscillating cylinder'
family: cw-zero-extension
hypothesis: [other, infinite, torsion, acyclic, suspension, oscillating]
hypothesis_phrase: '$X=F\vee T$, $Y=W$ and the cylinder is attached'
order: 12
witness: {m: TopologyByExample.CWZeroExtension.Model.double, s: 'true', o: 'false'}
witness_proofs:
  other: by decide
  infinite: by decide
  torsion: by decide
  acyclic: by decide
  suspension: by decide
  oscillating: by decide
example: 'the wedge $F\vee T\vee W\vee C$'
example_name: 'the wedge $F\vee T\vee W\vee C$'
construction: base
forms:
  subject: 'the four-square wedge with the doubled binary icosahedral complex, a suspended real projective plane and an oscillating cylinder'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F\vee T$ and $Y=W$. Attach the cylinder at the common vertex
to obtain $F\vee T\vee W\vee C$.

## Description

The [infinite](../../families/cw-zero-extension/values/infinite.md)
fundamental group has [torsion](../../families/cw-zero-extension/values/torsion.md)
but [trivial abelianisation](../../families/cw-zero-extension/values/first.md).
The extra suspension gives [torsion in degree two](../../families/cw-zero-extension/values/suspension-torsion.md).
The cylinder introduces [infinitely many homeomorphism orbits](../../families/cw-zero-extension/values/infinite-orbits.md).
