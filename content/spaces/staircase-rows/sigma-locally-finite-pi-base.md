---
value: false
status: lean
lean: TopologyByExample.StaircaseRows.not_sigmaLocallyFinitePiBase
---
Let $\mathcal B$ be a locally finite family of nonempty open sets.
Only finitely many rows $D_r$ can contain a member of $\mathcal B$.
Indeed, otherwise take a sequence $s$ of distinct such row labels
and choose $V_i\in\mathcal B$ with $V_i\subseteq D_{s(i)}$.
These sets are distinct. Each $V_i$ contains a tail of its row
and so meets $T(s(i),i)$. Every neighbourhood of either point
of $Q_s$ thus meets all but finitely many $V_i$, contradicting
local finiteness.

Countably many locally finite families can therefore supply
members inside only countably many rows. A $\pi$-base must
supply one inside each of the uncountably many nonempty open
rows. $\blacksquare$
