---
name: 'Uncountably many edges from a single code'
order: 27
when: [many]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.large_edges
---
## Statement

If $A$ is uncountable and some $a$ has an outgoing edge to
every other code, then $E$ is uncountable.

## Proof

The second endpoints of these edges cover $A\setminus\{a\}$.
Counting the edges would therefore count $A$. $\blacksquare$
