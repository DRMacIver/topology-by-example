---
name: Absence of arcs
status: lean
lean: TopologyByExample.SineInsertionConstruction.no_arc
---
## Statement

There is no continuous injective map $I \to M$.

## Proof

If $f : I \to M$ were continuous and injective, then $f$ would be a path in $M$ with $f(0) \ne f(1)$, contradicting that $M$ is [totally path-disconnected](../totally-path-disconnected.md). $\blacksquare$
