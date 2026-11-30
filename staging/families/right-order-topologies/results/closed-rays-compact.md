---
name: Closed rays are compact
status: lean
lean: Topology.IsUpper.isCompact_Ici
order: 6
---
## Statement

Let $X$ be a linearly ordered set with its right order topology, and let $a \in X$. The closed ray
$[a, \to) = \{x : x \ge a\}$ is compact.

## Proof

Let $\mathcal{U}$ be a cover of $[a, \to)$ by open sets. Some $U \in \mathcal{U}$ contains $a$.
Since [every open set is an upper set](open-sets-chain.md), $U$ contains every $x \ge a$, so the
single set $U$ covers $[a, \to)$. $\blacksquare$
