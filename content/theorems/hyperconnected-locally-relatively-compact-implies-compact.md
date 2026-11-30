---
name: Hyperconnected locally relatively compact spaces are compact
kind: implication
hypotheses: [hyperconnected, locally-relatively-compact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace
cross_ids:
  pi-base: [T000498]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[locally relatively compact](../properties/locally-relatively-compact.md) space
is compact.

## Proof

Let $X$ be hyperconnected and locally relatively compact. If $X$ is empty, it is
compact. Otherwise choose $x \in X$ and an open set $U \ni x$ with
$\overline{U}$ compact. The set $U$ is open and nonempty, so it meets every
nonempty open set of $X$, since $X$ is hyperconnected. So $U$ is dense, and
$\overline{U} = X$. Hence $X$ is compact. $\blacksquare$
