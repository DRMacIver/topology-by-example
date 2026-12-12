---
name: Countable extent and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.countable-extent, arg1.countable-extent]
  - [~arg1.t1, ~arg1.countable-extent, result.countable-extent]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countableExtent_reflect
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.countableExtent_reflect, fun _ ↦ TopologyByExample.AlexandroffDuplicate.countableExtent_preserve⟩"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[countable extent](../properties/countable-extent.md), then so does $X$. The converse
holds when $X$ is [T₁](../properties/t1.md).

## Proof

Countable extent passes to the closed inner copy.

Suppose $X$ is T₁ with countable extent and $S\subseteq D(X)$ is uncountable. Since
each fibre has two points, $p[S]$ is uncountable and has an accumulation point $x$. In
any basic neighbourhood $B(U,F)$ of $i(x)$, the set $U\setminus(F\setminus\{x\})$ is
still a neighbourhood of $x$ in $X$. It therefore meets $p[S]$ at some $y\ne x$. A
point of $S$ above $y$ then belongs to $B(U,F)$ and differs from $i(x)$.
$\blacksquare$
