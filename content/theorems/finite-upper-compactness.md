---
name: Compact neighbourhoods in the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~result.weakly-locally-compact, arg1.weakly-locally-compact]
  - [~arg1.t1, ~result.weakly-locally-compact, arg1.discrete]
  - [~arg1.t1, ~result.compact, arg1.finite]
status: lean
lean: TopologyByExample.FiniteUpper.compact_union
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.FiniteUpper.weaklyLocallyCompact_of_upper X _ h,
  fun h k ↦ @TopologyByExample.FiniteUpper.discrete_of_weaklyLocallyCompact X _ h k,
  fun h k ↦ @TopologyByExample.FiniteUpper.finite_of_compact X _ h k⟩
---
## Statement

If the [finite upper hyperspace](../operators/finite-upper.md) is weakly
locally compact, so is $X$. For $T_1$ spaces $X$, weak local compactness
of $H(X)$ forces $X$ to be discrete, and compactness forces $X$ to be finite.

## Proof

For a compact family $K\subseteq H(X)$, the union $\bigcup K$ is compact.
Given an open cover of this union, the boxes of finite unions of cover
members cover $K$ since each $A\in K$ is finite. Finitely many boxes
suffice, and the finitely many original cover members used in them cover
$\bigcup K$. If $K$ is a neighbourhood of $\{x\}$ it contains a box
$\Box U$ with $U$ an open neighbourhood of $x$, so $\bigcup K$ contains $U$.

Now suppose $X$ is $T_1$ and $\Box U\subseteq K$. If $U$ were infinite,
the boxes $\Box(X\setminus\{u\})$ for $u\in U$ would cover $H(X)$.
No nonempty finite selection covers $\Box U$, since the set of excluded
points itself lies in $\Box U$ and in none of the selected boxes.
This contradicts compactness of $K$. Thus $U$ is finite. Each point
with a finite open neighbourhood in a $T_1$ space is isolated. Taking
$K=H(X)$ and $U=X$ gives the compact case. $\blacksquare$
