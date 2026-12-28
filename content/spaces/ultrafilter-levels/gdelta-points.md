---
value: true
status: lean
lean: TopologyByExample.UltrafilterLevels.gdelta
---
Each level has [cardinality below every measurable cardinal](../../properties/below-measurable.md).
Indeed $L_0$ has size continuum and $L_{i+1}$ embeds in the double
power set of $L_i$. The bound passes to power sets. To see this,
suppose every countably complete ultrafilter on $A$ is principal
and $p$ is countably complete on $\mathcal P(A)$. Let $B$ consist
of those $a\in A$ for which $p$ concentrates on sets containing $a$.
If $p$ does not concentrate on $\{B\}$, choose a point of
$C\mathbin{\triangle}B$ for every $C\ne B$. The image of $p$ under
this choice is principal on $A$, contradicting the definition of $B$.

Fix $x\in L_m$ and $n<m$. At level $n$ the point $x$ induces a free
ultrafilter $p$ such that each member of $p$ contains the trace of an
open neighbourhood of $x$. For $m=n+1$ use $x$ itself. For the
induction step take the ultrafilter sum of the ultrafilters induced by
points of $L_{m-1}$, using $x$ as the outer ultrafilter. This sum
contains all cofinite sets. For a member $A$ of the sum, take the
union of the open neighbourhoods with trace contained in $A$ at
level $n$ supplied by the induction hypothesis. The union meets
$L_{m-1}$ in a member of $x$, so adjoining $x$ gives an open
neighbourhood as required.

Since $p$ is countably incomplete, it has countably many members
with empty intersection. Take the corresponding neighbourhoods to
exclude $L_n$ from their intersection. Do this for every $n<m$ and
intersect also with the open set $\{x\}\cup\bigcup_{n<m}L_n$.
Only $x$ remains. $\blacksquare$
