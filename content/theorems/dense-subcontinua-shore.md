---
name: Shore sets from a dense union of subcontinua
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.ShoreSets.of_dense
---
## Statement

Let $A\subseteq X$ and $p\in X\setminus A$. Suppose that the compact
connected subsets of $X\setminus A$ containing $p$ have dense union
in $X$. Then $A$ is a [shore set](shore-set-open-test.md).

## Proof

Given finitely many nonempty open sets, choose for each one a member
of the family meeting it. Their union together with $\{p\}$ is compact,
connected and misses $A$. $\blacksquare$
