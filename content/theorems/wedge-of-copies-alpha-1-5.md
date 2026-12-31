---
name: 'Two cases preserving $\alpha_{1.5}$ in a wedge of copies'
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.alpha-1-5, ~arg2.finite, result.alpha-1-5]
  - [~arg1.t1, ~arg2.alpha-1-5, arg1.has-nontrivial-convergent-sequence, result.alpha-1-5]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Alpha.wedge_copies
lean_proof: >-
  ⟨fun h a b ↦ TopologyByExample.Alpha.copies_half_finite a,
   fun h a ↦ or_iff_not_imp_left.mpr (TopologyByExample.Alpha.copies_half_no_sequence a)⟩
---
## Statement

Let $X$ be a nonempty [$T_1$ space](../properties/t1.md).
The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$
has [$\alpha_{1.5}$](../properties/alpha-1-5.md) in either of the
following cases.

* $X$ has $\alpha_{1.5}$ and $L$ is finite.
* $L$ has $\alpha_{1.5}$ and $X$ has no
  [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Use the [two products argument](wedge-of-copies-alpha-preservation.md).
It suffices to show that $X\times L$ and $X\times L_0$ have
$\alpha_{1.5}$, where $L_0$ is $L$ with the indiscrete topology.
The restriction off the vertex and the injective choice of
representatives at the vertex both preserve disjointness.

In the first case neither $L$ nor $L_0$ has a convergent sequence of
distinct points. In the second, $L$ has $\alpha_{1.5}$ by hypothesis
and $L_0$ has it by first countability. Both cases now follow from the
[product theorem](product-alpha-1-5-no-sequence.md). $\blacksquare$
