---
name: Density
status: lean
lean: TopologyByExample.TodorcevicPairs.Tower.density_eq
---
## Statement

The density of $X$ equals $\mathfrak t$.

## Proof

Every singleton support belongs to $X$. Hence for each $i$ the open set
of supports containing $i$ is nonempty. The union of a dense family of
supports must therefore cover $\mathfrak t$. Each support is
[bounded](bounded.md), and $\mathfrak t$ is
[regular](../../../theorems/tower-number-regular.md), so the family
has at least $\mathfrak t$ members. For the reverse bound take one
point from each nonempty basic open set specified by finitely many
coordinates. There are at most $\mathfrak t$ such sets. $\blacksquare$
