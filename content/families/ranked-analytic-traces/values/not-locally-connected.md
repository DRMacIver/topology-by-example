---
property: locally-connected
value: false
when: [continuous, noncompact]
status: lean
lean: TopologyByExample.RankedTrace.no_local_connection
lean_proof: 'TopologyByExample.RankedTrace.no_local_connection h_continuous h_noncompact'
---
A base of connected open sets would be a base of
[ordinary open intervals](../results/connected-opens.md).
The [closed copy](../results/embedding.md) $K$ of $X$ would then
be compact, a contradiction. $\blacksquare$
