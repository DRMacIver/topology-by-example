---
name: Projective covering properties of a private co-countable extension
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~arg1.lindelof, ~arg1.projectively-sigma-compact, ~arg2.projectively-sigma-compact, result.projectively-sigma-compact]
  - [~arg1.lindelof, ~arg1.projectively-menger, ~arg2.projectively-menger, result.projectively-menger]
  - [~arg1.lindelof, ~arg1.projectively-hurewicz, ~arg2.projectively-hurewicz, result.projectively-hurewicz]
  - [~arg1.lindelof, ~arg1.projectively-rothberger, ~arg2.projectively-rothberger, result.projectively-rothberger]
  - [~arg1.lindelof, ~arg1.functionally-countable, ~arg2.functionally-countable, result.functionally-countable]
  - [~arg1.lindelof, ~arg1.projectively-gamma, ~arg2.functionally-countable, result.projectively-gamma]
  - [~arg1.lindelof, ~arg1.functionally-countable, ~arg2.projectively-gamma, result.projectively-gamma]
lean_proof: >-
  ⟨fun _ h k ↦ (TopologyByExample.PrivateCocountableExtension.projective_additive TopologyByExample.Projectively.sigmaCompact_stable TopologyByExample.Projectively.sigmaCompact_additive).mpr ⟨h, k⟩,
  fun _ h k ↦ (TopologyByExample.PrivateCocountableExtension.projective_additive TopologyByExample.Projectively.menger_stable TopologyByExample.Projectively.menger_additive).mpr ⟨h, k⟩,
  fun _ h k ↦ (TopologyByExample.PrivateCocountableExtension.projective_additive TopologyByExample.Projectively.hurewicz_stable TopologyByExample.Projectively.hurewicz_additive).mpr ⟨h, k⟩,
  fun _ h k ↦ (TopologyByExample.PrivateCocountableExtension.projective_additive TopologyByExample.Projectively.rothberger_stable TopologyByExample.Projectively.rothberger_additive).mpr ⟨h, k⟩,
  fun _ h k ↦ TopologyByExample.PrivateCocountableExtension.functionallyCountable_iff.mpr ⟨h, k⟩,
  fun _ h k ↦ (TopologyByExample.PrivateCocountableExtension.projective_iff TopologyByExample.Projectively.gamma_stable).mpr (TopologyByExample.Projectively.gamma_stable.sum_functionallyCountable h k),
  fun _ h k ↦ (TopologyByExample.PrivateCocountableExtension.projective_iff TopologyByExample.Projectively.gamma_stable).mpr ((TopologyByExample.Projectively.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.Projectively.gamma_stable.sum_functionallyCountable k h))⟩
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.projective_iff
---
## Statement

Suppose $X$ is nonempty and [Lindelöf](../properties/lindelof.md).
The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ agrees with $X\sqcup N$ on each of the
[five projective covering properties](projective-selection-continuous-images.md)
and on [functional countability](../properties/functionally-countable.md).

For functional countability, projective σ-compactness and the projective
Menger, Hurewicz and Rothberger properties this amounts to requiring the
property on both $X$ and $N$. For the projective γ property it suffices
that one constituent has it and the other is functionally countable.

## Proof

The sum is a [continuous image](private-cocountable-extension-projective-reflection.md).
Conversely take a continuous map to a separable metrizable space. The image
of $X$ together with the images of
[countably many exceptional copies](private-cocountable-extension-exceptional-copies.md)
cover the range. This gives a countable cover by continuous images of
$X\sqcup N$. Pair the restriction to $X$ with that to each exceptional
copy, including one arbitrary copy in case the exceptional family is empty.
Apply the [countable image theorem](projective-selection-countable-images.md)
and test the range by its identity. For real-valued maps the same cover
gives a countable range when the sum is functionally countable.

Now use the sum theorems for [functional countability](sum-functionally-countable.md),
[the four additive properties](sum-projective-selection.md) and
[the projective γ property](sum-projectively-gamma-functionally-countable.md). $\blacksquare$
