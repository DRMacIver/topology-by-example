---
value: true
status: lean
lean: TopologyByExample.LimitRows.extension_smallDiagonal
---
The [added points](../../theorems/katetov-extension-remainder.md)
together with $p$ form a closed discrete subset $R$. Indeed $p$ is
closed in the Hausdorff extension, and the original space is an
open neighbourhood of $p$ missing all added points.

The complement of $R$ is the union of the rows. Every subset of
the rows of size at most $\mathfrak c$ is clopen in the original
space, since a neighbourhood of $p$ can omit that entire subset.
Such sets
[extend to clopen sets](../../theorems/katetov-extension-countably-many-clopen-sets.md)
with the same traces on the rows. Apply the
[clopen trace criterion](../../theorems/small-diagonal-clopen-traces.md).
$\blacksquare$
