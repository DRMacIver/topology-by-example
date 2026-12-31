---
name: 'Fréchet–Urysohn properties at infinity in locally relatively compact meta-Lindelöf spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.strongly-frechet-urysohn, result.strongly-frechet-urysohn]
  - [~arg1.locally-relatively-compact, ~arg1.meta-lindelof, ~arg1.strictly-frechet-urysohn, result.strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.strict_onePoint_relative_meta
lean_proof: >-
  ⟨fun l m ↦ @TopologyByExample.Alpha.frechet_onePoint_relative_meta X t l m,
  fun l m ↦ @TopologyByExample.Alpha.strong_onePoint_relative_meta X t l m,
  fun l m ↦ @TopologyByExample.Alpha.strict_onePoint_relative_meta X t l m⟩
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md). Each of the
[Fréchet–Urysohn](../properties/frechet-urysohn.md),
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) and
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
properties passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md) $X^*$.

## Proof

At points of $X$ intersect each given set with the open subspace $X$
and use the corresponding selection property there. At $\infty$ let
$(A_n)$ be any sequence of subsets of $X^*$ with
$\infty\in\bigcap_n\overline{A_n}$. Apply
[countable selection at infinity](one-point-relative-meta-countable-selection.md)
to the families $\mathcal S_n=\{\{a\}:a\in A_n\}$. The selected
singletons give a sequence $a_n\in A_n$ tending to $\infty$.
This proves strict selection there and covers the cases of decreasing
or constant families as well. $\blacksquare$
