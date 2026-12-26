---
name: 'Four-square wedge with the real projective plane and an oscillating cylinder'
family: cw-zero-extension
hypothesis: [plane, finite, torsion, nonacyclic, no-suspension, oscillating]
hypothesis_phrase: '$X=F$, $Y=P$ and the cylinder is attached'
order: 2
witness: {m: TopologyByExample.CWZeroExtension.Model.plane, s: 'false', o: 'false'}
witness_proofs:
  plane: by decide
  finite: by decide
  torsion: by decide
  nonacyclic: by decide
  no-suspension: by decide
  oscillating: by decide
example: 'the wedge $F\vee P\vee C$'
example_name: 'the wedge $F\vee P\vee C$'
construction: base
forms:
  subject: 'the four-square wedge with the real projective plane and an oscillating cylinder'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F$ and $Y=P$. Attach the cylinder at the common vertex
to obtain $F\vee P\vee C$.

## Description

Its [fundamental group has order two](../../families/cw-zero-extension/values/finite.md)
and its [first integral homology](../../families/cw-zero-extension/values/not-first.md)
contains an element of order two.
The cylinder introduces [infinitely many homeomorphism orbits](../../families/cw-zero-extension/values/infinite-orbits.md).
