---
name: 'Concentration on a countable set bounds the Lindelöf degree of the $G_\delta$ modification'
kind: general
concerns:
  properties: [lindelof-gdelta-modification, lindelof]
status: lean
lean: TopologyByExample.NodecMartin.degree
---
## Statement

Let $Q$ be a countable subset of a space $X$, and let $\kappa$ be an
infinite cardinal with $\kappa^+<\mathfrak b$, where $\mathfrak b$ is
the [bounding number](../axioms/bounding-number-aleph-one.md).
Suppose that $|X\setminus U|\le\kappa$ for every open set
$U\supseteq Q$. Then the Lindelöf degree of the
[$G_\delta$ modification](../operators/gdelta-modification.md) of $X$,
the least infinite cardinal $\lambda$ such that every open cover has a
subcover of cardinality at most $\lambda$, is at most $\kappa$.

## Proof

Use the [cover characterization](gdelta-modification-degree.md)
of the degree. Given a cover by $G_\delta$ sets, first choose
countably many to cover $Q$. By the
[concentration theorem](countable-core-gdelta-concentration.md),
at most $\kappa$ points remain. Use one further member per point. $\blacksquare$
