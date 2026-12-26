---
value: true
status: lean
lean: TopologyByExample.HittingFilter.Good.strongFan
lean_proof: TopologyByExample.HittingFilter.Good.strongFan (TopologyByExample.HittingFilter.exists_good required_pos_ch).choose_spec
---
Suppose $x\in\overline{A_i}$ for each $i$. If $x$ belongs to some
$A_i$, choose it there and choose arbitrarily from the other sets.

Otherwise $x=0$, since the other points are
[isolated](almost-discrete.md). Each $A_i$ meets every $U\in\mathcal F$,
since it meets the neighbourhood $U\cup\{0\}$ and omits $0$.
Use the [first filter condition](index.md) to choose $e(i)\in A_i$.
Every open neighbourhood of $0$ meets all sufficiently late blocks
$C_n(e)$, so $0$ lies in the closure of the chosen points. $\blacksquare$
