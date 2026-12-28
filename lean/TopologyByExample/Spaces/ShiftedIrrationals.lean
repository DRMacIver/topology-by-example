/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparableSubmaximalDiscrete
public import TopologyByExample.Theorems.ProjectiveProperties
public import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.Theorems.CompactPartitionReal
import TopologyByExample.Theorems.ProjectiveSizes
import TopologyByExample.Theorems.TinyBundle014

/-!
# A translate of the irrationals in the pointed rational extension

This subspace retains the countable dense set of rationals. It admits
a continuous bijection to Baire space, so it is not projectively Menger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ShiftedIrrationals

open PointedExtension

/-- Translate the ordinary irrational points before taking the subspace topology. -/
abbrev Space := ↥{x : PointedRationalExtension | Irrational (Real.sqrt 2 + toReal x)}

private def rat (q : ℚ) : Space :=
  ⟨toReal.symm q, irrational_sqrt_two.add_ratCast q⟩

instance : Nontrivial Space := by
  refine ⟨rat 0, rat 1, fun h ↦ ?_⟩
  have : ((0 : ℚ) : ℝ) = ((1 : ℚ) : ℝ) :=
    toReal.symm.injective (congrArg Subtype.val h)
  simp at this

theorem separable : SeparableSpace Space := by
  refine ⟨range rat, countable_range _, IsInducing.subtypeVal.dense_iff.mpr ?_⟩
  have hd := PointedRationalExtension.denseTrace.dense_preimage
  have hs : toReal ⁻¹' range ((↑) : ℚ → ℝ) ⊆ (Subtype.val : Space → _) '' range rat := by
    rintro x ⟨q, he⟩
    exact ⟨_, mem_range_self q, show toReal.symm q = x from toReal.symm_apply_eq.mpr he⟩
  exact fun x ↦ closure_mono hs (hd x.val)

theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  have : SigmaClosedDiscreteSpace PointedRationalExtension :=
    PointedRationalExtension.sigmaClosedDiscrete
  exact SigmaClosedDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective

theorem submetrizable : SubmetrizableSpace Space :=
  RealExtension.submetrizableSpace_of_continuous_injective
    (continuous_toReal.comp continuous_subtypeVal) (toReal.injective.comp Subtype.val_injective)

private def shift (x : Space) : ↥{t : ℝ | Irrational t} :=
  ⟨Real.sqrt 2 + toReal x.val, x.property⟩

private theorem continuous_shift : Continuous shift :=
  (continuous_const.add (continuous_toReal.comp continuous_subtypeVal)).subtype_mk _

private theorem surjective_shift : Surjective shift := by
  intro t
  let x : PointedRationalExtension := toReal.symm (t.val - Real.sqrt 2)
  have he : Real.sqrt 2 + toReal x = t.val := by simp [x]
  refine ⟨⟨x, ?_⟩, Subtype.ext he⟩
  change Irrational _
  rw [he]
  exact t.property

theorem not_projectivelyMenger : ¬ ProjectivelyMenger Space := by
  intro h
  have hm := CoverGames.menger_iff_selection.mp (h _ shift continuous_shift surjective_shift)
  obtain ⟨e⟩ := CompactPartitions.irrational_homeomorph
  exact hm.not_isDominating_range e.continuous fun g ↦
    ⟨g, e.surjective g, Filter.Eventually.of_forall fun _ ↦ le_rfl⟩

end TopologyByExample.ShiftedIrrationals
