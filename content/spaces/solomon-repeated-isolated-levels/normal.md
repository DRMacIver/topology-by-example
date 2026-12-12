---
value: false
status: lean
lean: TopologyByExample.SolomonVariant.not_normalSpace
---
## Proof

Write $p:Y\to S$ for projection. Fix a free ultrafilter on $\mathbb N$.
For open $U\subseteq Y$ define its trace on $S$ by including $x\in D$ if
$\{n:(x,n)\in U\}$ belongs to the ultrafilter, and $x\notin D$ if
$(x,\infty)\in U$. This trace is open. At a residual point of the trace
take a product neighbourhood whose intersection with $Y$ lies in $U$.
Its second factor contains all but finitely many natural numbers, so its
first factor lies in the trace. The other points of the trace are isolated.

Disjoint open sets have disjoint traces, since two members of the ultrafilter
must intersect. If $Y$ were normal, pull back two disjoint closed sets of
$S$ along $p$, separate their preimages by disjoint open sets, then take
traces. These would be disjoint open neighbourhoods of the original closed
sets, contradicting [nonnormality of Solomon’s space](../solomon-scattered/normal.md). $\blacksquare$
