---
name: 'Placing the trace in an interval'
order: 23
status: lean
lean: TopologyByExample.RankedTrace.insert_copy
---
## Statement

Every nondegenerate closed interval contains a whole copy $g[K]$.

## Proof

By the [spacing estimate](code.md), any two points of $K$ are at
distance at most $2q_0=1/2$. For $u<v$, move one point of $K$ to
$(u+v)/2$ by an affine map of slope $v-u$. $\blacksquare$
