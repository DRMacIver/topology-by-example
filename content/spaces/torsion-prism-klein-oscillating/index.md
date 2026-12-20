---
name: 'Prism over the Klein bottle attachment with an oscillating cylinder attached'
family: torsion-prisms
hypothesis: [single, klein, no-plane, oscillating]
hypothesis_phrase: '$Y=K$ and one oscillating cylinder is attached'
order: 2
witness: {m: TopologyByExample.TorsionPrisms.Model.klein, o: 'false'}
witness_proofs:
  single: by decide
  klein: by decide
  no-plane: by decide
  oscillating: by decide
example: 'a prism over the Klein bottle attachment with an oscillating cylinder attached'
example_name: 'a prism over the Klein bottle attachment with an oscillating cylinder attached'
construction: base
forms:
  subject: 'a prism over the Klein bottle attachment with an oscillating cylinder attached'
---
## Definition

In the [family of prisms](../../families/torsion-prisms/index.md) take
$Y=K$. Form the prism $Y\times [0,1]$. Attach one
[oscillating cylinder](../oscillating-cylinder/index.md) by identifying
the left endpoint of its base with a vertex of the prism.

## Description

The attachment gives
[infinitely many homeomorphism orbits](../../families/torsion-prisms/values/not-orbits.md)
while preserving [asphericity](../../families/torsion-prisms/values/asph.md)
and [torsion in first homology](../../families/torsion-prisms/values/not-first.md).
