---
name: Density of a cone with attached lines
order: 6
when: [nonempty]
status: lean
lean: TopologyByExample.AttachedCone.density
---
## Statement

For nonempty $X$ the density of $A(X)$ is $\max(|X|,\mathfrak c)$.

## Proof

A dense subset meets each open punctured line and so has at least
as many points as there are lines. This is already the
[cardinality of the whole space](cardinality.md). $\blacksquare$
