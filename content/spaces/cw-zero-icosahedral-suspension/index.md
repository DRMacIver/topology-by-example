---
name: 'Four-square wedge with the acyclic binary icosahedral complex and a suspended real projective plane'
family: cw-zero-extension
hypothesis: [other, finite, torsion, acyclic, suspension, plain]
hypothesis_phrase: '$X=F\vee T$, $Y=K$ and the cylinder is omitted'
order: 7
witness: {m: TopologyByExample.CWZeroExtension.Model.icosahedral, s: 'true', o: 'true'}
witness_proofs:
  other: by decide
  finite: by decide
  torsion: by decide
  acyclic: by decide
  suspension: by decide
  plain: by decide
example: 'the wedge $F\vee T\vee K$'
example_name: 'the wedge $F\vee T\vee K$'
construction: base
forms:
  subject: 'the four-square wedge with the acyclic binary icosahedral complex and a suspended real projective plane'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F\vee T$ and $Y=K$. Omit the cylinder
to obtain $F\vee T\vee K$.

## Description

The [fundamental group has order 120](../../families/cw-zero-extension/values/finite.md)
but [first integral homology vanishes](../../families/cw-zero-extension/values/first.md).
The extra suspension gives [torsion in degree two](../../families/cw-zero-extension/values/suspension-torsion.md).
The wedge has [finitely many homeomorphism orbits](../../families/cw-zero-extension/values/orbits.md).
