---
name: 'Concentration and the Lindelöf degree of the Gδ modification'
kind: general
concerns:
  properties: [lindelof-gdelta-modification, lindelof]
status: lean
lean: TopologyByExample.NodecMartin.degree
---
## Statement

Suppose $X$ has a countable subset $Q$ such that every open
superset of $Q$ misses at most $\kappa$ points. For infinite
$\kappa$ with $\kappa^+<\mathfrak b$, the Lindelöf degree of the
[$G_\delta$ modification](../operators/gdelta-modification.md)
of $X$ is at most $\kappa$.

## Proof

Use the [cover characterization](gdelta-modification-degree.md)
of the degree. Given a cover by $G_\delta$ sets, first choose
countably many to cover $Q$. By the
[concentration theorem](countable-core-gdelta-concentration.md),
at most $\kappa$ points remain. Use one further member per point. $\blacksquare$
