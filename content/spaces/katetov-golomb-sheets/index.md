---
name: Katětov extension of the joined Golomb sheets
construction:
  operator: katetov-extension
  args: [golomb-sheets]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.GolombSheets.extension_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.GolombSheets.extension_nontrivial}
lean:
  type: TopologyByExample.KatetovExtension TopologyByExample.GolombSheets.Space
  module: TopologyByExample.Spaces.KatetovGolomb
forms:
  subject: the Katětov extension of the joined Golomb sheets
---
## Definition

Take the [Katětov extension](../../operators/katetov-extension.md) of
the [Golomb sheets joined at the even integers](../golomb-sheets/index.md).
Write $X$ for the joined sheets and $O_i$ for the odd part of sheet $i$.
Each new point is a free open trace $q$ on $X$. Basic neighbourhoods of
$q$ have the form $\{q\}\cup U$ for $U\in q$.

## Description

The joined sheets are
[superconnected](../golomb-sheets/superconnected.md) and
have [countable closed pseudocharacter](../golomb-sheets/countable-closed-pseudocharacter.md),
so they are [Hausdorff](../../theorems/countable-closed-pseudocharacter-implies-t2.md).
Thus the extension is
[superconnected](../../theorems/katetov-extension-superconnected.md)
and [H-closed](../../theorems/katetov-extension-h-closed.md).
It fails both [strong star-Lindelöfness](strongly-star-lindelof.md) and
[countable tightness](countable-tightness.md).
