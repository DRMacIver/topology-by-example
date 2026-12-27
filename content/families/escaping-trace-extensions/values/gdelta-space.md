---
property: gdelta-space
when: [regular, developable, incomplete]
value: false
status: lean
lean: TopologyByExample.EscapingTraces.Data.not_gdelta
lean_proof: 'TopologyByExample.EscapingTraces.Data.not_gdelta M h_incomplete'
---
If every closed set in $Y$ were a $G_\delta$,
[avoidance would hold](../results/gdelta.md).
As $X$ is developable, this would make
[$Y$ developable](../results/development.md),
contrary to [incompleteness of $X$](not-developable.md). $\blacksquare$
