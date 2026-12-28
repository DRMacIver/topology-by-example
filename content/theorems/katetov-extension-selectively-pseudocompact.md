---
name: Selective pseudocompactness reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.selectively-pseudocompact, arg1.has-isolated-point, arg1.selectively-pseudocompact]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_selectivelyPseudocompact
lean_proof: fun ht h ↦ or_iff_not_imp_left.mpr fun hi ↦ @TopologyByExample.KatetovExtension.reflect_selectivelyPseudocompact _ _ ht hi h
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space without
[isolated points](../properties/has-isolated-point.md).
If its [Katětov extension](../operators/katetov-extension.md)
$\kappa(X)$ is [selectively pseudocompact](../properties/selectively-pseudocompact.md),
then so is $X$.

## Proof

A sequence of nonempty open subsets of $X$ consists of
[open sets in the extension](katetov-extension-embedding.md).
Choose a point from each so that the sequence of choices has a
cluster point in $\kappa(X)$. Then it also has a cluster point in
$X$, by the [closed range argument](katetov-extension-countably-pracompact.md)
for sequences without cluster points. $\blacksquare$
