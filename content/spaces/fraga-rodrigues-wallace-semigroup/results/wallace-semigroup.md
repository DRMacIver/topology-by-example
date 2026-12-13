---
name: Commutative Tychonoff Wallace semigroup
status: lean
lean: TopologyByExample.Spaces.FragaRodriguesWallace.wallace_isWallaceSemigroup
order: 10
references:
- {source: fraga-rodrigues-2026-wallace-problem, locator: "Corollary 1.2"}
---
## Statement

Under coordinatewise addition, $S$ is a commutative, Hausdorff, countably compact, two-sided cancellative topological semigroup that is not a group.

## Proof

Addition on $S$ is the restriction of continuous commutative addition on the topological group $G$, so $S$ is a commutative topological monoid with two-sided cancellation inherited from $G$. It is [Hausdorff](../t2.md) and [countably compact](../countably-compact.md). Fixing any basis generator $e_i \in S$, no element $y \in S$ satisfies $e_i + y = 0$ because $(e_i + y)(i) = 1 + y(i) \ge 1 > 0$, so $S$ is not a group. $\blacksquare$
