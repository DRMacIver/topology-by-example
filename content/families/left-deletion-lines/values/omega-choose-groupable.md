---
property: omega-choose-groupable
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.groupable
lean_proof: 'by subst I; exact TopologyByExample.LeftDeletion.Line.groupable'
when: [countable]
---
The countable-deletion refinement of the ordinary real line has
[groupable $\omega$-subcovers](../../countable-deletions/values/omega-choose-groupable.md).
Use [preservation under continuous images](../../../theorems/omega-choose-groupable-continuous-images.md)
for the identity map, which is [continuous](omega-menger.md). $\blacksquare$
