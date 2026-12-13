---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.anticompact
---
The free ultrafilters form a closed discrete subspace $M$, since the
natural numbers are isolated and $\mathbb N\cup\{F\}$ is open for each
$F\in M$. Thus a compact set $K$ contains only finitely many members of
$M$.

Suppose $K\cap\mathbb N$ were infinite. For each of those finitely many
ultrafilters in turn, split the current infinite set into two infinite
parts and retain a part outside the ultrafilter. The final infinite
set $B$ belongs to none of the ultrafilters in $K$, since subsets of
a nonmember cannot be members. Thus $K\cap\widetilde B=B$.
As $\widetilde B$ is [clopen](results/clopen-sets.md), this would make
the infinite discrete space $B$ compact. $\blacksquare$
