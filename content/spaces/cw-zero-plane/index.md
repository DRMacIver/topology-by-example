---
name: 'Four-square wedge with the real projective plane'
family: cw-zero-extension
hypothesis: [plane, finite, torsion, nonacyclic, no-suspension, plain]
hypothesis_phrase: '$X=F$, $Y=P$ and the cylinder is omitted'
order: 1
witness: {m: TopologyByExample.CWZeroExtension.Model.plane, s: 'false', o: 'true'}
witness_proofs:
  plane: by decide
  finite: by decide
  torsion: by decide
  nonacyclic: by decide
  no-suspension: by decide
  plain: by decide
example: 'the wedge $F\vee P$'
example_name: 'the wedge $F\vee P$'
construction: base
forms:
  subject: 'the four-square wedge with the real projective plane'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F$ and $Y=P$. Omit the cylinder
to obtain $F\vee P$.

## Description

Its [fundamental group has order two](../../families/cw-zero-extension/values/finite.md)
and its [first integral homology](../../families/cw-zero-extension/values/not-first.md)
contains an element of order two.
The wedge has [finitely many homeomorphism orbits](../../families/cw-zero-extension/values/orbits.md).
