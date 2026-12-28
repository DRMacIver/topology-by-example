---
value: true
status: lean
lean: TopologyByExample.AlephFans.sheets_closedPseudocharacter
---
The [regular diagonal](../aleph-fans/regular-gdelta-diagonal.md)
of $Y$ gives it [countable closed pseudocharacter](../../theorems/regular-gdelta-diagonal-implies-countable-closed-pseudocharacter.md).
At $[t,y]$ first restrict the integer coordinate. The projection
to the first countable Hausdorff [Golomb space](../golomb-space/index.md) is continuous,
so pulling back countably many open neighbourhoods with closures
isolating $t$ leaves only the layer at $t$. For even $t$ this is
one point.

If $t$ is odd, take also the strips $S(U)$ for countably many
open neighbourhoods $U$ of $y$ whose closures intersect in $\{y\}$.
When $z\notin\overline U$, the open strip $S(Y\setminus\overline U)$
separates $[t,z]$ from $S(U)$. The closures of the chosen open
sets therefore isolate $[t,y]$. $\blacksquare$
