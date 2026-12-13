---
name: 'Second-countable Hausdorff $\sigma$-compact spaces are developable'
kind: implication
hypotheses: [second-countable, t2, sigma-compact]
conclusion: developable
status: lean
lean: TopologyByExample.Develop.sigma
---
## Statement

Second-countable Hausdorff $\sigma$-compact spaces are developable.

## Proof

Cover the space by countably many compact subspaces. Each is closed
and metrizable, being compact Hausdorff and second countable. Each open
set meets each such subspace in a countable union of relatively closed
sets, hence in a countable union of sets closed in the whole space.

For each basic open set $U$ and each closed piece $F$ in a countable
closed cover of $U$, use the open cover $\{U,X\setminus F\}$. The star
of each point of $F$ is $U$. Enumerating these covers gives a development. $\blacksquare$
