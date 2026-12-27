---
name: The Hurewicz property on co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.hurewicz, arg1.hurewicz]
  - [~result.hurewicz, arg2.hurewicz]
  - [~arg1.hurewicz, ~arg2.hurewicz, result.hurewicz]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableExtension.hurewicz_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff.mp (TopologyByExample.CocountableExtension.hurewicz_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff.mp (TopologyByExample.CocountableExtension.hurewicz_iff.mp h)).2,
  fun h k ↦ TopologyByExample.CocountableExtension.hurewicz_iff.mpr (TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff.mpr ⟨h, k⟩)⟩
---
## Statement

Let $X$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ has [the Hurewicz property](../properties/hurewicz.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
Equivalently, both $X$ and $N$ must be Hurewicz.

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](hurewicz-inducing-closed-range.md).

Suppose $X\sqcup N$ is Hurewicz and take open covers $\mathcal U_n$
of $C(X,N)$. For each $n$ form the open cover of $X\sqcup N$ by sets
[caught without marked copies](cocountable-extension-cover-games.md)
by members of $\mathcal U_n$. Choose finitely many caught sets
[with eventual coverage](hurewicz-indexed-selections.md) in each round
and retain the corresponding members of $\mathcal U_n$. All their
exceptional copies together form a countable family.

Every base point $x$ is now covered eventually. So is each point in a
nonexceptional copy belonging to $x$, since a selected set caught over
$x$ brings the entire copy with it. For a nonexceptional free copy use
any fixed base point.

The space $N$ is Hurewicz by the [sum theorem](sum-hurewicz.md).
On each exceptional copy apply indexed Hurewicz selection to the traces
of the covers, retaining the original labels. Give these copies distinct
natural number labels. In round $n$ add all selections for copies labelled
at most $n$. Each selection stays finite and every point is covered
eventually.

The equivalence with the two individual conditions is the [sum theorem](sum-hurewicz.md). $\blacksquare$
