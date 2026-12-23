---
value: true
status: lean
lean: TopologyByExample.CondensedSpecialLuzin.rothberger
lean_proof: TopologyByExample.CondensedSpecialLuzin.rothberger required_pos_ch
---
If $x\in L\setminus C$, then some open $V\ni x$ meets $L$ in a countable set, and $V$ contains no point of $C$. So $C$
is closed in $L$. Since $L$ is [Rothberger](../special-luzin-set/rothberger.md), it is enough to pass
the property to a closed subspace.

Given open covers $\mathcal U_n$ of $C$, enlarge each member $U$ to the open subset $U\cup(L\setminus C)$ of $L$. A selection covering $L$
gives one from the original covers which covers $C$. $\blacksquare$
