---
name: A countable clopen set containing the column limits
order: 6
when: [bounded]
status: lean
lean: TopologyByExample.ColumnGap.Data.exists_countable_clopen
---
## Statement

If the layer increments admit a common cutoff, there is a countable clopen
subset of $Y$ containing all the column limits.

## Proof

Let $g$ be a common cutoff and put $W=\bigcup_n T(n,g(n))$. This set is
open and countable. It contains all the column limits and no ordinal
points. At each positive ordinal point $e_s(\alpha)$ remove the finitely
many points of $W$ from the block $K_s(\alpha)$. This gives an open
neighbourhood disjoint from $W$. All remaining points outside $W$
are isolated. Thus $W$ is closed. $\blacksquare$
