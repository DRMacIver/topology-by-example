---
name: 'Aspherical wedge with torsion in first homology'
family: aspherical-wedges
hypothesis: [plane, torsion, plain]
hypothesis_phrase: '$F\vee P$ without the cylinder'
order: 3
witness: {m: TopologyByExample.AsphericalWedges.Choice.plane, o: 'true'}
witness_proofs:
  plane: by decide
  torsion: by decide
  plain: by decide
example: 'the aspherical wedge $F\vee P$'
example_name: 'the aspherical wedge $F\vee P$'
construction: base
forms:
  subject: 'the aspherical wedge with torsion in first homology'
---
## Definition

In the [family of aspherical fixed-point wedges](../../families/aspherical-wedges/index.md)
take $F\vee P$ and omit the cylinder.

## Description

The [fundamental group is torsion-free](../../families/aspherical-wedges/values/torsion-free.md)
even though [first homology contains an element of order two](../../families/aspherical-wedges/values/not-first.md).
The wedge has [finitely many homeomorphism orbits](../../families/aspherical-wedges/values/orbits.md)
and [every continuous self-map fixes a point](../../families/aspherical-wedges/values/fixed.md).
