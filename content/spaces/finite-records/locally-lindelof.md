---
value: false
status: lean
lean: TopologyByExample.FiniteRecords.not_locallyLindelof
---
Take any neighbourhood $U$ of $x$ and choose $B(x,n)\subseteq U$.
Fix $k$ larger than both $n$ and $r(x)$. For each $i\in I$ take a
point $y_i$ of rank $k$ with label $i$ and
$$
M(y_i)=A(y_i)=\{y_i\}\cup M(x).
$$
All these points lie in $B(x,n)$. Thus $U$ meets the
[closed discrete level](sigma-closed-discrete.md) of rank $k$ in an
uncountable set. This intersection is closed discrete in $U$, so $U$
cannot be Lindelöf. $\blacksquare$
