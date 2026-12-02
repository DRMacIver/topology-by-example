---
name: Neighbourhoods of a whole middle fibre
status: lean
lean: TopologyByExample.Solomon.exists_deleted_interval_subset_trace
---
## Statement

Let $r\in(0,1)$, and let $U$ be an open set containing every middle point
$p_{r,s}$ with $s\in\mathcal F_r$. There are $l<r<b$ such that every
$x\in(l,b)\setminus\{r\}$ belongs to the isolated trace of $U$.

## Proof

If no left interval $(l,r)$ lay in the trace, its complement would contain a
strictly increasing sequence in $(r-i_r,r)$ converging to $r$. Maximality
would give $s\in\mathcal F_r$ meeting that sequence infinitely. This
contradicts the cofinite support neighbourhood required by $p_{r,s}\in U$.

For the right interval, reflect a sequence of omitted points approaching $r$
from above. Apply the same maximality argument to the reflected increasing
sequence. Infinitely many of the omitted points would then lie in $s^*$,
again contradicting the cofinite neighbourhood at $p_{r,s}$. Combining the
two intervals gives the stated deleted neighbourhood. $\blacksquare$
