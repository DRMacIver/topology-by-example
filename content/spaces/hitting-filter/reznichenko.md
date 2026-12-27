---
value: true
status: lean
lean: TopologyByExample.HittingFilter.Good.reznichenko
lean_proof: TopologyByExample.HittingFilter.Good.reznichenko (TopologyByExample.HittingFilter.exists_good required_pos_ch).choose_spec
---
If $x\in\overline A\setminus A$, then $x=0$ and $A$ is positive.
Indeed, the other points are [isolated](almost-discrete.md) and $A$
meets $U\cup\{0\}$ for each $U\in\mathcal F$. Apply the
[first filter condition](index.md) to the constant sequence $A_i=A$.
The disjoint finite sets $C_n(e)$ lie in $A$ and every neighbourhood
of $0$ meets all but finitely many of them. $\blacksquare$
