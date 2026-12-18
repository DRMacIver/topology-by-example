---
name: Convergence in a cofinite row extension
kind: transfer
operator: cofinite-row
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~arg1.sequential, result.sequential]
  - [~arg1.frechet-urysohn, result.frechet-urysohn]
status: lean
lean: TopologyByExample.CofiniteRow.sequential
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.firstCountable,
  fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.sequential,
  fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.frechetUrysohn⟩
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) preserves
first countability, sequentiality and the Fréchet–Urysohn property.

## Proof

Given a countable open neighbourhood basis at $x\in X$, take all unions
of a basis member with a tail $\{d_n:n\ge k\}$. These form a countable
neighbourhood basis at $x$ in the extension. Each added point is isolated.

Suppose $X$ is sequential and $S$ is sequentially closed in the extension.
Then $S\cap X$ is closed in $X$. If $S$ contains infinitely many added
points, a subsequence of $(d_n)$ in $S$ converges to every point of $X$.
Thus $X\subseteq S$, so the complement of $S$ is open. Otherwise $S$
is the union of $S\cap X$ and finitely many closed singletons. In either
case $S$ is closed.

Now suppose $X$ is Fréchet–Urysohn and $x\in\overline S$ for an arbitrary
subset $S$ of the extension. At an isolated point take the constant
sequence. For $x\in X$ the same subsequence argument applies if $S$ contains
infinitely many added points. Otherwise a tail misses $S$, so $x$ lies
in the closure in $X$ of $S\cap X$. A sequence in $S\cap X$ converging
to $x$ in $X$ also converges to $x$ in the extension. $\blacksquare$
