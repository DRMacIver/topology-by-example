---
name: 'Four-square wedge with the Higman order complex, a suspended real projective plane and an oscillating cylinder'
family: cw-zero-extension
hypothesis: [other, infinite, torsion-free, acyclic, suspension, oscillating]
hypothesis_phrase: '$X=F\vee T$, $Y=H$ and the cylinder is attached'
order: 16
witness: {m: TopologyByExample.CWZeroExtension.Model.higman, s: 'true', o: 'false'}
witness_proofs:
  other: by decide
  infinite: by decide
  torsion-free: by decide
  acyclic: by decide
  suspension: by decide
  oscillating: by decide
example: 'the wedge $F\vee T\vee H\vee C$'
example_name: 'the wedge $F\vee T\vee H\vee C$'
construction: base
forms:
  subject: 'the four-square wedge with the Higman order complex, a suspended real projective plane and an oscillating cylinder'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F\vee T$ and $Y=H$. Attach the cylinder at the common vertex
to obtain $F\vee T\vee H\vee C$.

## Description

Its [fundamental group](../../families/cw-zero-extension/results/fundamental-group.md)
is Higman’s group. This [infinite](../../families/cw-zero-extension/values/infinite.md)
group is [torsion-free](../../families/cw-zero-extension/values/torsion-free.md)
and has [trivial abelianisation](../../families/cw-zero-extension/values/first.md).
The extra suspension gives [torsion in degree two](../../families/cw-zero-extension/values/suspension-torsion.md).
The cylinder introduces [infinitely many homeomorphism orbits](../../families/cw-zero-extension/values/infinite-orbits.md).
