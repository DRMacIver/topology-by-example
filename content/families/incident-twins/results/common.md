---
name: 'Lifting every clopen partition'
order: 14
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.common_countable
---
## Statement

Suppose $K$ is selective. For every clopen $T\subseteq K$
the two projected closures in the [lifting criterion](lifting.md)
meet in a countable set.

## Proof

Apply the [common limit theorem](../../isolated-twin-deletions/results/common.md)
to $T$ followed by copies of $K\setminus T$. $\blacksquare$
