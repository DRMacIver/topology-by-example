---
value: false
status: lean
lean: TopologyByExample.SupportScott.not_wellFiltered
---
Write $q_j=a_{j+1}$. For every $m$, eventually $c_m(q_j)=c_m(o)$.
This follows by induction since $S(q_j)=\{o,q_j\}$ and the digit at
$m$ agrees with that of $o$ for $j>m$. As $o$ belongs to every
support, $q_j$ converges to every point.

Each tail $K_i=\{q_j:j\ge i\}$ is compact since it contains a limit
of the sequence. Its points are maximal in the
[specialisation order](results/order.md), so it is saturated.
These nonempty compact saturated sets decrease to the empty set.
Taking the empty open set therefore contradicts
[well-filteredness](../../properties/well-filtered.md). $\blacksquare$
