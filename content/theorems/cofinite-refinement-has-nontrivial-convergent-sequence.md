---
name: Injective convergent sequences and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.CofiniteRefinement.nontrivialConvergentSequence_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) if and only if $X$ does.

## Proof

An injective sequence eventually avoids every finite set. Thus if it
converges in $X$, it converges to the same point in $R(X)$. The converse
holds since every open set of $X$ stays open. $\blacksquare$
