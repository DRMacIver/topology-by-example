---
name: 'Compact sets meet only finitely many batches'
kind: general
concerns: {properties: [compact, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.Ordered.compact_finite
---
## Statement

Suppose the compact-valued maps $R_n$ in the
[batch construction](compact-point-game-batches.md) satisfy
the [escape condition](compact-point-game-late.md). Each compact
set $C$ meets only finitely many of the batches $D_i$.

## Proof

Otherwise take the first $\omega$ indices of batches meeting
$C$, in increasing order, and choose one point $p_j$ of $C$
from each. By avoidance between batches $p_m\notin R_i(p_n)$
whenever $n<m$, for every $i$. The escape condition rules out
this sequence in $C$. $\blacksquare$
