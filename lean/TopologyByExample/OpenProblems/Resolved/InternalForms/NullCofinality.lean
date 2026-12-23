/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Null
import TopologyByExample.OpenProblems.Resolved.LindelofCones.SlalomUniv
import Mathlib.MeasureTheory.Measure.WithDensityFinite

/-!
# The equation `cof(𝒩) = ℵ₁` in a transitive model

By a theorem of Bartoszyński the ideal of null sets of reals has a cofinal family of size `ℵ₁` if
and only if `ℵ₁` slaloms capture all functions on the natural numbers. We prove the implication
from slaloms to null sets, which completes the equivalence. Hence the slalom property, stated for a
transitive model of ZFC, is a form of the equation `cof(𝒩) = ℵ₁` for this model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open MeasureTheory Set Filter Topology Function
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

/-- If `ℵ₁` sequences of small open sets capture all others, then `ℵ₁` null sets of reals are
cofinal among all null sets. Embed the real line in a product of countably many two-point spaces. -/
theorem SmallCovers.nullCofinalityAlephOne (h : SmallCovers) : NullCofinalityAlephOne := by
  classical
  let ν : Measure ℝ := (volume : Measure ℝ).toFinite
  obtain ⟨g, hg, hgi⟩ := MeasurableSpace.measurable_injection_nat_bool_of_countablySeparated ℝ
  let e : ℕ → OmegaOne := (Infinite.natEmbedding OmegaOne)
  have he : Injective e := (Infinite.natEmbedding OmegaOne).injective
  let ψ (x : ℝ) : Pt := extend e (g x) fun _ ↦ false
  let r (y : Pt) : ℕ → Bool := y ∘ e
  have hrψ (x : ℝ) : r (ψ x) = g x := extend_comp he _ _
  have hr : Continuous r := by fun_prop
  have hψ : Measurable ψ := by
    refine measurable_pi_iff.mpr fun a ↦ ?_
    by_cases ha : ∃ n, e n = a
    · obtain ⟨n, rfl⟩ := ha
      simpa only [ψ, he.extend_apply] using measurable_pi_iff.mp hg n
    · simpa only [ψ, extend_apply' _ _ _ ha] using measurable_const
  have hs : (range e).Countable := countable_range e
  obtain ⟨V, hV⟩ := h (ν.map ψ) (range e) inferInstance hs
  refine ⟨fun ξ ↦ ψ ⁻¹' ⋂ j, V ξ j, fun ξ ↦ ?_, fun H hH ↦ ?_⟩
  · refine absolutelyContinuous_toFinite _ (le_antisymm (ge_of_tendsto' (hV.tendsto ξ) fun j ↦ ?_)
      zero_le)
    rw [Measure.map_apply hψ (measurableSet_of_isOpen hs (hV.isOpen ξ j) (hV.det ξ j))]
    exact measure_mono (preimage_mono (iInter_subset _ j))
  · obtain ⟨B, hHB, hB, hB0⟩ := exists_measurable_superset_of_null hH
    have hB1 : ν.map g (g '' B) = 0 := by
      rw [Measure.map_apply hg (hB.image_of_measurable_injOn hg hgi.injOn),
        hgi.preimage_image]
      exact toFinite_absolutelyContinuous _ hB0
    have hO (k : ℕ) : ∃ O ⊇ g '' B, IsOpen O ∧ ν.map g O < ((k : ℝ≥0∞) + 1)⁻¹ :=
      (g '' B).exists_isOpen_lt_of_lt _ (by rw [hB1]; simp)
    choose O hBO hO hOk using hO
    have hU (k : ℕ) : ν.map ψ (r ⁻¹' O k) = ν.map g (O k) := by
      have hd : Det (range e) (r ⁻¹' O k) := fun x y hxy hx ↦ by
        have : r x = r y := funext fun n ↦ hxy _ (mem_range_self n)
        rwa [mem_preimage, ← this]
      rw [Measure.map_apply hψ (measurableSet_of_isOpen hs ((hO k).preimage hr) hd),
        Measure.map_apply hg (hO k).measurableSet, ← preimage_comp]
      exact congrArg ν (congrArg (· ⁻¹' O k) (funext hrψ))
    obtain ⟨ξ, hξ⟩ := hV.capture (fun k ↦ r ⁻¹' O k) (fun k ↦ (hO k).preimage hr)
      (fun k x y hxy hx ↦ by
        have : r x = r y := funext fun n ↦ hxy _ (mem_range_self n)
        rwa [mem_preimage, ← this])
      (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (ENNReal.tendsto_inv_nat_nhds_zero.comp (tendsto_add_atTop_nat 1)) (fun _ ↦ zero_le)
        fun k ↦ by
          simpa only [hU, comp_apply, Nat.cast_add, Nat.cast_one] using (hOk k).le)
    refine ⟨ξ, fun x hx ↦ mem_iInter.mpr fun j ↦ ?_⟩
    obtain ⟨k, hk⟩ := hξ j
    refine hk ?_
    rw [mem_preimage, hrψ]
    exact hBO k (mem_image_of_mem g (hHB hx))

/-- The slalom property is equivalent to the equation `cof(𝒩) = ℵ₁`. -/
theorem slalomProperty_iff_nullCofinalityAlephOne : SlalomProperty ↔ NullCofinalityAlephOne :=
  ⟨fun h ↦ h.smallCovers.nullCofinalityAlephOne, NullCofinalityAlephOne.slalomProperty⟩

end TopologyByExample.ConeSpaces

namespace TopologyByExample.Forcing

/-- The equation `cof(𝒩) = ℵ₁` in the model `M`, in the form given by Bartoszyński's theorem: in `M`
at most `ℵ₁` slaloms capture all functions from `ω` to `ω`. -/
@[expose] def NullCofinalityAlephOneIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  SlalomPropertyIn M

/-- A closed sentence expressing `cof(𝒩) = ℵ₁` in every transitive model. -/
theorem NullCofinalityAlephOneIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ NullCofinalityAlephOneIn M) :=
  SlalomPropertyIn.exists_sentence

/-- In the universe of all sets the internal statement says that `cof(𝒩) = ℵ₁`. -/
theorem nullCofinalityAlephOneIn_univ_iff :
    NullCofinalityAlephOneIn (Set.univ : Set ZFSet.{0}) ↔ ConeSpaces.NullCofinalityAlephOne :=
  slalomPropertyIn_univ_iff.trans ConeSpaces.slalomProperty_iff_nullCofinalityAlephOne

end TopologyByExample.Forcing
