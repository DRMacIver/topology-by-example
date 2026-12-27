---
name: Projective covering properties pass to a copy
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.projectively-sigma-compact, arg2.projectively-sigma-compact]
  - [~result.projectively-menger, arg2.projectively-menger]
  - [~result.projectively-hurewicz, arg2.projectively-hurewicz]
  - [~result.projectively-rothberger, arg2.projectively-rothberger]
  - [~result.projectively-gamma, arg2.projectively-gamma]
  - [~result.functionally-countable, arg2.functionally-countable]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.CocountableExtension.projective_copy TopologyByExample.Projectively.sigmaCompact_stable h,
  fun h ↦ TopologyByExample.CocountableExtension.projective_copy TopologyByExample.Projectively.menger_stable h,
  fun h ↦ TopologyByExample.CocountableExtension.projective_copy TopologyByExample.Projectively.hurewicz_stable h,
  fun h ↦ TopologyByExample.CocountableExtension.projective_copy TopologyByExample.Projectively.rothberger_stable h,
  fun h ↦ TopologyByExample.CocountableExtension.projective_copy TopologyByExample.Projectively.gamma_stable h,
  TopologyByExample.CocountableExtension.functionallyCountable_copy⟩
status: lean
lean: TopologyByExample.CocountableExtension.projective_copy
---
## Statement

Each of the [five projective covering properties](projective-selection-continuous-images.md)
and [functional countability](../properties/functionally-countable.md)
passes from the [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ to $N$.

## Proof

If $N$ is empty all six properties hold. Otherwise choose a free copy
of $N$. It is clopen, so retract onto it by a constant on the complement.
The projective properties and
[functional countability](functionally-countable-continuous-images.md)
pass to continuous images. $\blacksquare$
