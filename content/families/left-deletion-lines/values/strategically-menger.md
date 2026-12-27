---
property: strategically-menger
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.strategic
lean_proof: 'by subst I; exact TopologyByExample.LeftDeletion.Line.strategic'
when: [countable]
---
As in the [finite selections for $\omega$-covers](omega-menger.md),
the line is a continuous image of the countable-deletion refinement
of the usual real line. The latter is
[strategically $k$-Menger](../../countable-deletions/values/strategically-k-menger.md),
hence [strategically Menger](../../../theorems/strategically-k-menger-implies-strategically-menger.md).
Apply [preservation under continuous images](../../../theorems/countable-images-menger-games.md). $\blacksquare$
