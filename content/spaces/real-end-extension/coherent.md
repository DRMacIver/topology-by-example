---
value: true
status: lean
lean: TopologyByExample.RealEndExtension.coherent
---
Let $K,L$ be compact saturated sets and let an ultrafilter contain
$K\cap L$. Compactness gives limits $A\in K$ and $B\in L$ for this
ultrafilter.

The two limits must be comparable for [end extension](results/order.md).
Otherwise some $a\in A$ and $b\in B$ satisfy $B\notin U(A,a)$
and $A\notin U(B,b)$. Both neighbourhoods belong to the ultrafilter.
Yet a common member would force $A$ and $B$ to agree through
$\min(a,b)$, contradicting one of the two exclusions.

The larger limit belongs to both sets by saturation. Thus every such
ultrafilter has a limit in $K\cap L$, proving compactness. $\blacksquare$
