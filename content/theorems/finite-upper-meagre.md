---
name: Meagreness of the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.t1, ~arg1.countable, ~result.second-category, arg1.has-isolated-point]
status: lean
lean: TopologyByExample.FiniteUpper.meagre
lean_proof: >-
  fun h k hs ↦ Classical.byContradiction fun hi ↦
  hs (@TopologyByExample.FiniteUpper.meagre X _ h k hi)
---
## Statement

If $X$ is a countable $T_1$ space without isolated points, its
[finite upper hyperspace](../operators/finite-upper.md) is meagre.

## Proof

Fix $A\in H(X)$. If a nonempty open box $\Box U$ were contained in
$\overline{\{A\}}$, then $U\subseteq A$. Indeed, for $x\in U\setminus A$
the box of $X\setminus A$ would be an open neighbourhood of $\{x\}$
missing $A$. But a nonempty finite open set in a $T_1$ space consists
of isolated points. Thus every singleton in $H(X)$ is nowhere dense,
and there are only countably many of them. $\blacksquare$
