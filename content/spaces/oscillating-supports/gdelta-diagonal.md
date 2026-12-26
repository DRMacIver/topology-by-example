---
value: false
status: lean
lean: TopologyByExample.OscillatingSupports.not_gdeltaDiagonal
---
If the diagonal were a $G_\delta$, [Lindelöfness](hereditarily-lindelof.md)
would give [countably many separating coordinates](../../theorems/lindelof-diagonal-coordinates.md).
Take a countable rank $\delta$ above the ranks of all those coordinates.
Choose a row which is [one at an admitted label](../../theorems/oscillating-supports-finite-patterns.md)
of rank $\delta$. Its representing rank is larger than $\delta$.
Truncate the row to rank $\delta$ by keeping its values on $D_\delta$
and setting all others to zero. Local constancy on each earlier rank gives a new code at
rank $\delta$. In the [finiteness condition](index.md) replace each
$K$ by $K\cap D_\delta$, since earlier rows vanish at every higher
rank. Thus the result is again a row. The two rows agree on all the selected coordinates and
differ at the prescribed label. $\blacksquare$
