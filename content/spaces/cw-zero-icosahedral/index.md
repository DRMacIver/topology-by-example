---
name: 'Four-square wedge with the acyclic binary icosahedral complex'
family: cw-zero-extension
hypothesis: [other, finite, torsion, acyclic, no-suspension, plain]
hypothesis_phrase: '$X=F$, $Y=K$ and the cylinder is omitted'
order: 5
witness: {m: TopologyByExample.CWZeroExtension.Model.icosahedral, s: 'false', o: 'true'}
witness_proofs:
  other: by decide
  finite: by decide
  torsion: by decide
  acyclic: by decide
  no-suspension: by decide
  plain: by decide
example: 'the wedge $F\vee K$'
example_name: 'the wedge $F\vee K$'
construction: base
forms:
  subject: 'the four-square wedge with the acyclic binary icosahedral complex'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F$ and $Y=K$. Omit the cylinder
to obtain $F\vee K$.

## Description

The [fundamental group has order 120](../../families/cw-zero-extension/values/finite.md)
but [first integral homology vanishes](../../families/cw-zero-extension/values/first.md).
The integral homology is [torsion-free](../../families/cw-zero-extension/values/free.md).
The wedge has [finitely many homeomorphism orbits](../../families/cw-zero-extension/values/orbits.md).
