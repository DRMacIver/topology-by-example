---
name: 'Four-square wedge with the Klein bottle attachment and an oscillating cylinder'
family: cw-zero-extension
hypothesis: [other, infinite, torsion-free, nonacyclic, no-suspension, oscillating]
hypothesis_phrase: '$X=F$, $Y=L$ and the cylinder is attached'
order: 18
witness: {m: TopologyByExample.CWZeroExtension.Model.klein, s: 'false', o: 'false'}
witness_proofs:
  other: by decide
  infinite: by decide
  torsion-free: by decide
  nonacyclic: by decide
  no-suspension: by decide
  oscillating: by decide
example: 'the wedge $F\vee L\vee C$'
example_name: 'the wedge $F\vee L\vee C$'
construction: base
forms:
  subject: 'the four-square wedge with the Klein bottle attachment and an oscillating cylinder'
---
## Definition

In the [family of fixed-point wedges](../../families/cw-zero-extension/index.md)
take $X=F$ and $Y=L$. Attach the cylinder at the common vertex
to obtain $F\vee L\vee C$.

## Description

The [fundamental group is torsion-free](../../families/cw-zero-extension/values/torsion-free.md)
but [first integral homology](../../families/cw-zero-extension/values/not-first.md)
contains an element of order two.
The cylinder introduces [infinitely many homeomorphism orbits](../../families/cw-zero-extension/values/infinite-orbits.md).
