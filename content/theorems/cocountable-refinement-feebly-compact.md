---
name: 'Feeble compactness in cocountable refinements'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.feebly-compact, arg1.has-isolated-point, result.feebly-compact]
  - [~result.feebly-compact, arg1.feebly-compact]
status: lean
lean: TopologyByExample.CocountableRefinement.feeblyCompact_iff
lean_proof: >-
  ⟨fun hb ht hx ↦ or_iff_not_imp_left.mpr (fun hi ↦ (TopologyByExample.CocountableRefinement.feeblyCompact_iff hi).mpr hx),
  fun hr ↦ TopologyByExample.FeeblyCompactSpace.dense_image hr TopologyByExample.CocountableRefinement.continuous_toOrig
  TopologyByExample.CocountableRefinement.toOrig_surjective.denseRange⟩
---
## Statement

If a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space $X$ without [isolated points](../properties/has-isolated-point.md)
is [feebly compact](../properties/feebly-compact.md), then its
[cocountable refinement](../operators/cocountable-refinement.md)
is feebly compact. Conversely, if the refinement is feebly compact,
then so is $X$, without further hypotheses.

## Proof

Suppose first that $X$ is feebly compact, Baire and $T_1$,
with no isolated points. Replace each refined open set $W$ by the
[open set $E(W)$](cocountable-refinement-open-supports.md) in $X$
containing it. Given a sequence of nonempty refined open sets $W_n$, take
a point $x$ each of whose original neighbourhoods meets infinitely
many terms of the sequence $E(W_n)$. If $V$ is any refined open
neighbourhood of $x$, then $E(V)$ is an original neighbourhood.
Whenever $E(V)$ meets $E(W_n)$, the set $V$ meets $W_n$.

Conversely, the identity from the refinement onto $X$ is continuous.
Apply [preservation under continuous surjections](feebly-compact-dense-images.md). $\blacksquare$
