---
name: 'Four-square wedge with the Higman order complex and a suspended real projective plane'
family: cw-zero-extension
hypothesis: [other, infinite, torsion-free, acyclic, suspension, plain]
hypothesis_phrase: '$X=F\vee T$, $Y=H$ and the cylinder is omitted'
order: 15
witness: {m: TopologyByExample.CWZeroExtension.Model.higman, s: 'true', o: 'true'}
witness_proofs:
  other: by decide
  infinite: by decide
  torsion-free: by decide
  acyclic: by decide
  suspension: by decide
  plain: by decide
example: 'the wedge $F\vee T\vee H$'
example_name: 'the wedge $F\vee T\vee H$'
construction: base
forms:
  subject: 'the four-square wedge with the Higman order complex and a suspended real projective plane'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F\vee T$ and $Y=H$. Omit the cylinder
to obtain $F\vee T\vee H$.

## Description

Its [fundamental group](../../families/cw-zero-extension/results/fundamental-group.md)
is Higman’s group. This [infinite](../../families/cw-zero-extension/values/infinite.md)
group is [torsion-free](../../families/cw-zero-extension/values/torsion-free.md)
and has [trivial abelianisation](../../families/cw-zero-extension/values/first.md).
The extra suspension gives [torsion in degree two](../../families/cw-zero-extension/values/suspension-torsion.md).
The wedge has [finitely many homeomorphism orbits](../../families/cw-zero-extension/values/orbits.md).
