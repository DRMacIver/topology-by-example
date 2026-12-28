---
name: 'Sequential pseudocompactness in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.sequentially-pseudocompact, arg1.has-isolated-point, result.sequentially-pseudocompact]
  - [~result.sequentially-pseudocompact, arg1.sequentially-pseudocompact]
status: lean
lean: TopologyByExample.CocountableRefinement.sequentiallyPseudocompact_iff
lean_proof: >-
  ⟨fun hb ht hx ↦ or_iff_not_imp_left.mpr (fun hi ↦ (TopologyByExample.CocountableRefinement.sequentiallyPseudocompact_iff hi).mpr hx),
  fun hr ↦ TopologyByExample.SequentiallyPseudocompactSpace.dense_image hr TopologyByExample.CocountableRefinement.continuous_toOrig
  TopologyByExample.CocountableRefinement.toOrig_surjective.denseRange⟩
---
## Statement

If a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space $X$ without [isolated points](../properties/has-isolated-point.md)
is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md), then its
[cocountable refinement](../operators/cocountable-refinement.md)
is sequentially pseudocompact. Conversely, if the refinement is sequentially pseudocompact,
then so is $X$, without further hypotheses.

## Proof

Suppose first that $X$ is sequentially pseudocompact, Baire and $T_1$,
with no isolated points. Replace each refined open set $W$ by the
[open set $E(W)$](cocountable-refinement-open-supports.md) in $X$
containing it. Given a sequence of nonempty refined open sets $W_n$, choose
a subsequence $E(W_{n_k})$ and a point $x$ whose every original
neighbourhood meets all but finitely many terms. Each refined open
neighbourhood $V$ of $x$ has $E(V)$ meeting all but finitely many
$E(W_{n_k})$, so $V$ meets all but finitely many $W_{n_k}$.

Conversely, the identity from the refinement onto $X$ is continuous.
Apply [preservation under continuous surjections](sequentially-pseudocompact-dense-images.md). $\blacksquare$
