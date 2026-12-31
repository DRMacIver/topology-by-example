---
name: 'The five $\alpha$-properties pass to the one-point compactification of a sequentially compact space under $R_1$ or unique sequential limits'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.sequentially-compact, ~arg1.r1, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.sequentially-compact, ~result.unique-sequential-limits, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.sequentially-compact, ~arg1.r1, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.sequentially-compact, ~result.unique-sequential-limits, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.sequentially-compact, ~arg1.r1, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.sequentially-compact, ~result.unique-sequential-limits, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.sequentially-compact, ~arg1.r1, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.sequentially-compact, ~result.unique-sequential-limits, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.sequentially-compact, ~arg1.r1, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.sequentially-compact, ~result.unique-sequential-limits, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.Alpha.onePoint_sequentiallyCompact
lean_proof: >-
  ⟨fun s r ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .one (.inl r),
  fun s u ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .one (.inr u),
  fun s r ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .half (.inl r),
  fun s u ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .half (.inr u),
  fun s r ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .two (.inl r),
  fun s u ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .two (.inr u),
  fun s r ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .three (.inl r),
  fun s u ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .three (.inr u),
  fun s r ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .four (.inl r),
  fun s u ↦ @TopologyByExample.Alpha.onePoint_sequentiallyCompact X t s .four (.inr u)⟩
---
## Statement

Let $X$ be [sequentially compact](../properties/sequentially-compact.md),
with [one-point compactification](../operators/one-point-compactification.md)
$X^*$. Suppose $X$ is [$R_1$](../properties/r1.md) or $X^*$ has
[unique sequential limits](../properties/unique-sequential-limits.md).
Then each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md) passes from $X$ to $X^*$.

## Proof

At ordinary points remove $\infty$ from each row and apply the given
property in $X$.

Suppose a countably infinite set converges to $\infty$. Enumerate its
ordinary points without repetition. This sequence converges to $\infty$
and has a subsequence converging to some $x\in X$. This contradicts
uniqueness if $X^*$ has unique sequential limits.

If $X$ is $R_1$, the subsequence together with $x$ is compact in
$X$ and its closure is still compact. Indeed it is the preimage of
the compact image in the Hausdorff Kolmogorov quotient, whose open
sets pull back to all the open sets of $X$. Its complement in $X^*$
is a neighbourhood of $\infty$ missing the entire subsequence, again
a contradiction. Hence there are no rows to test at $\infty$.
$\blacksquare$
