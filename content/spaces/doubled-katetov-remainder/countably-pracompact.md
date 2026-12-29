---
value: true
status: lean
lean: TopologyByExample.DoubledKatetovRemainder.countablyPracompact
---
Take the [dense set](dense-isolated-points.md) $D$. Given a sequence
$u:\mathbb N\to D$, fix a free ultrafilter $v$ on its index set and
let $q=\{A\subseteq D:u^{-1}(A)\in v\}$. This is an ultrafilter on $D$.

Choose $x$ over $q$ under the [projection](results/projection.md).
The trace of any neighbourhood of $x$ on $D$ belongs to $q$.
For principal $q$ the trace contains its generating point, and
for free $q$ this follows from the neighbourhood base at $P_q$.
Thus the set of indices of terms in each neighbourhood belongs to
$v$ and is infinite. This makes $x$ a cluster point. $\blacksquare$
