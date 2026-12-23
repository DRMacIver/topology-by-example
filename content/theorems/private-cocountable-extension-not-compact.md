---
name: Compactness properties fail in private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.k1-space]
  - [~result.core-compact]
  - [~result.sigma-compact]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.not_coreCompactSpace
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.not_compactlyCoherentSpace,
  TopologyByExample.PrivateCocountableExtension.not_coreCompactSpace,
  TopologyByExample.PrivateCocountableExtension.not_sigmaCompactSpace⟩
---
## Statement

If $X$ and $N$ are nonempty, then their [private co-countable
extension](../operators/private-cocountable-extension.md) $P(X,N)$ is not a [$k_1$-space](../properties/k1-space.md),
not [core-compact](../properties/core-compact.md) and not [σ-compact](../properties/sigma-compact.md).

## Proof

A compact set meets only finitely many copies of $N$, and every countable union of copies is [open and
closed](../operators/private-cocountable-extension.md).

*Not a $k_1$-space.* Let $A$ be the union of all copies. For a compact set $K$ the set $A\cap K$ is the intersection
of $K$ with a finite union of copies, so it is closed in $K$. But $A$ is not closed, because every neighbourhood of a
point of $X$ contains copies.

*Not σ-compact.* Countably many compact sets meet only countably many copies, but there are uncountably many.

*Not core-compact.* Let $x\in X$, and suppose that some open $V\ni x$ has the property that every open cover of the
extension has a finite subfamily covering $V$. The set $V$ contains infinitely many distinct copies $A_0,A_1,\dots$
that belong to $x$. The sets $P(X,N)\setminus\bigcup_{k\ge m}A_k$ with $m\in\mathbb N$ form an increasing open cover.
None of them contains $V$. This is a contradiction. $\blacksquare$
