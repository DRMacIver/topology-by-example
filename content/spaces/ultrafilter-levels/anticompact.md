---
value: true
status: lean
lean: TopologyByExample.UltrafilterLevels.anticompact
---
Let $K$ be compact. The open initial segments $\bigcup_{i<n}L_i$
cover the space, so $K$ meets only finitely many levels. By descending
induction suppose that only finitely many points of $K$ lie strictly
above level $n$.

If $K\cap L_n$ is infinite, map it onto a countable dense subset of the
usual interval $[0,5]$. Use those same values to define the map on the
rest of $L_n$. On each successive level assign to $p$ the limit along
$p$ of the preceding map. This gives a continuous map on the closed
tail $\bigcup_{i\ge n}L_i$. Indeed, the preimage of an open set becomes
open in the whole space on adjoining all levels below $n$, by the
definition of ultrafilter convergence.

The image of the compact intersection of $K$ with this tail is compact
and contains a dense subset of $[0,5]$, hence is the entire interval.
But it is countable, since only finitely many further values can come
from the higher levels of $K$. This contradiction proves the induction
step. $\blacksquare$
