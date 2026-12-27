---
name: "Countable induced topologies"
kind: general
concerns: {properties: [countably-many-open-sets]}
status: lean
lean: TopologyByExample.CountablyManyOpenSets.of_inducing
---
## Statement

Suppose $X$ has the topology induced by a map $f\colon X\to Y$.
If $Y$ has [countably many open sets](../properties/countably-many-open-sets.md),
then so does $X$.

## Proof

Each open subset of $X$ is the inverse image of an open subset of $Y$. $\blacksquare$
