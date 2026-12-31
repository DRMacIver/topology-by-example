---
name: 'All five $\alpha$-properties pass to the one-point compactification of locally relatively compact meta-Lindelöf spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.Alpha.onePoint_relative_meta
lean_proof: >-
  ⟨fun l m ↦ @TopologyByExample.Alpha.onePoint_relative_meta X t l m .one,
  fun l m ↦ @TopologyByExample.Alpha.onePoint_relative_meta X t l m .half,
  fun l m ↦ @TopologyByExample.Alpha.onePoint_relative_meta X t l m .two,
  fun l m ↦ @TopologyByExample.Alpha.onePoint_relative_meta X t l m .three,
  fun l m ↦ @TopologyByExample.Alpha.onePoint_relative_meta X t l m .four⟩
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md).
Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to its [one-point compactification](../operators/one-point-compactification.md)
$X^*$.

## Proof

At points of the open subspace $X$ delete $\infty$ from each row and
use the given property on $X$. At $\infty$ we prove $\alpha_1$.

Let $(R_n)$ be the given convergent rows. Every neighbourhood of
$\infty$ contains a cofinite subset of each $R_n$. By
[countable selection at infinity](one-point-relative-meta-countable-selection.md)
choose cofinite subsets $S_n\subseteq R_n$ such that each neighbourhood
of $\infty$ contains all but finitely many $S_n$. Then $\bigcup_n S_n$
converges to $\infty$, since each of the finitely many exceptional
sets contributes only finitely many points outside that neighbourhood.
This union almost contains every row and so meets all five requirements.
$\blacksquare$
