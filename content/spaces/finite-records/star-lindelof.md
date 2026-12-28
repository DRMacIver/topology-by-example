---
value: false
status: lean
lean: TopologyByExample.FiniteRecords.not_starLindelof
---
## Proof

Cover $X$ by the sets $U_x=B(x,r(x))$. A rank-zero point $y$
belongs only to $U_y$ by the [rank argument](sigma-closed-discrete.md).
If $U_y$ meets $U_x$ at $z$, then $y\in M(z)\subseteq A(z)$.
Since $r(y)=0\le r(x)$, we have $y\in A(x)$. Thus each $U_x$ meets
only finitely many of the rank-zero members. The star of a countable
subfamily covers only countably many of the
[uncountably many rank-zero points](cardinality-at-most-2-to-c.md).
$\blacksquare$
