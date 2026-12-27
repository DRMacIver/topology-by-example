/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerAvoid
public import TopologyByExample.Spaces.SplitPowerSize

/-!
# Lifting a Cantor copy through the projection

Over a compact set missing the split bases the projection is
a continuous injection from a compact space into a Hausdorff one.
Its inverse on the image therefore lifts the entire copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower OpenProblems.Solutions.TbeOp0149

variable (A : SplitSet)

theorem cantor_factor : ContainsCantorSet A.Point := by
  obtain ⟨f, hf, hi, ha⟩ := cantor_avoids A
  let Z := (base : A.Point → Cantor) ⁻¹' range f
  have : CompactSpace Z := isCompact_iff_compactSpace.mp
    (((isCompact_range hf).isClosed.preimage continuous_base).isCompact)
  let g (x : Z) := base x.val
  have hc : Continuous g := continuous_base.comp continuous_subtypeVal
  have hg : Injective g := by
    intro x y he
    refine Subtype.ext (ext_of he fun h ↦ ?_)
    obtain ⟨t, ht⟩ := x.property
    exact (ha t (ht.symm ▸ h)).elim
  let u (t : Cantor) : Z := ⟨mk (f t) false, ⟨t, rfl⟩⟩
  have hu : Continuous u := (hc.isClosedEmbedding hg).isEmbedding.continuous_iff.mpr hf
  have hj : Injective u := fun _ _ he ↦ hi (congrArg g he)
  exact ⟨Subtype.val ∘ u, IsEmbedding.subtypeVal.comp (hu.isClosedEmbedding hj).isEmbedding⟩

theorem cantor_power (I : Type) [Nonempty I] : ContainsCantorSet (I → A.Point) :=
  (cantor_factor A).embedding (A.diagonal I)

end TopologyByExample.MartinPower
