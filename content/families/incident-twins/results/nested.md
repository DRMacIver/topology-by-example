---
name: 'No nested base for the large complete graphs'
order: 12
when: [selective, full, many]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.not_nested
---
## Statement

Suppose $K$ is selective, $A$ is uncountable and the graph is
complete. Then $X$ has no base whose intersecting members are
always comparable by inclusion.

## Proof

Such a base would give
[continuous Urysohn separation](../../../theorems/nested-base-continuously-urysohn.md),
contrary to the [complete graph test](full.md). $\blacksquare$
