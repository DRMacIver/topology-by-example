---
name: Projective covering properties of a co-countable extension
kind: transfer
operator: cocountable-extension
clauses:
  - [~arg1.lindelof, ~arg2.projectively-sigma-compact, result.projectively-sigma-compact]
  - [~arg1.lindelof, ~arg2.projectively-menger, result.projectively-menger]
  - [~arg1.lindelof, ~arg2.projectively-hurewicz, result.projectively-hurewicz]
  - [~arg1.lindelof, ~arg2.projectively-rothberger, result.projectively-rothberger]
  - [~arg1.lindelof, ~arg2.projectively-gamma, result.projectively-gamma]
  - [~arg1.lindelof, ~arg2.functionally-countable, result.functionally-countable]
lean_proof: >-
  ⟨fun _ h ↦ (TopologyByExample.CocountableExtension.projective_iff TopologyByExample.Projectively.sigmaCompact_stable).mpr h,
  fun _ h ↦ (TopologyByExample.CocountableExtension.projective_iff TopologyByExample.Projectively.menger_stable).mpr h,
  fun _ h ↦ (TopologyByExample.CocountableExtension.projective_iff TopologyByExample.Projectively.hurewicz_stable).mpr h,
  fun _ h ↦ (TopologyByExample.CocountableExtension.projective_iff TopologyByExample.Projectively.rothberger_stable).mpr h,
  fun _ h ↦ (TopologyByExample.CocountableExtension.projective_iff TopologyByExample.Projectively.gamma_stable).mpr h,
  fun _ h ↦ TopologyByExample.CocountableExtension.functionallyCountable_iff.mpr h⟩
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CocountableExtension.projective_iff
---
## Statement

Suppose $X,N$ are nonempty and $X$ is [Lindelöf](../properties/lindelof.md).
The [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$
agrees with $N$ on each of the
[five projective covering properties](projective-selection-continuous-images.md)
and on [functional countability](../properties/functionally-countable.md).

## Proof

The properties [pass to $N$](cocountable-extension-projective-reflection.md).
For the converse take a continuous surjection onto a separable metrizable
space $Y$. Its value on $X$ occurs on all but
[countably many copies](cocountable-extension-exceptional-copies.md).
Consequently $Y$ is covered by countably many continuous images of $N$,
using the restrictions to exceptional copies and a constant map. Apply
the [countable image theorem](projective-selection-countable-images.md)
and test $Y$ by its identity. For a real-valued function the same argument
gives a countable range when $N$ is functionally countable. $\blacksquare$
