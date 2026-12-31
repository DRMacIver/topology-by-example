/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Projection
public import Mathlib.Topology.Order.DenselyOrdered

/-!
# Open sets and the real projection

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ}

/-- The continuous map to the ordinary real line. -/
def real (x : Twin S) : ℝ := x.label.val

theorem continuous_real : Continuous (real (S := S)) :=
  continuous_subtypeVal.comp continuous_label

private theorem half (x : Twin S) :
    ∃ W : Set ℝ, IsOpen W ∧ real x ∈ closure W ∧
      ∀ s : S, s.val ∈ W → s ∈ cone x := by
  by_cases h : x.side = true
  · refine ⟨Ioi (real x), isOpen_Ioi, ?_, fun s hs ↦ ?_⟩
    · rw [closure_Ioi]
      exact le_rfl
    · simpa [cone, h, real] using hs
  refine ⟨Iio (real x), isOpen_Iio, ?_, fun s hs ↦ ?_⟩
  · rw [closure_Iio]
    exact le_rfl
  · simpa [cone, h, real] using hs

/-- Every neighbourhood contains all but countably many points above
a real open set accumulating at its centre. -/
theorem shadow {U : Set (Twin S)} (hu : IsOpen U) {x} (hx : x ∈ U) :
    ∃ W : Set ℝ, IsOpen W ∧ real x ∈ closure W ∧ (real ⁻¹' W \ U).Countable := by
  obtain ⟨V, C, hv, hxv, hc, hs⟩ := open_iff.mp hu _ hx
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨W, hw, hxw, hn⟩ := half x
  refine ⟨O ∩ W, ho.inter hw, ho.inter_closure ⟨hxv, hxw⟩,
    (fibres _ hc).mono fun y hy ↦ ?_⟩
  exact by_contra fun h ↦ hy.2 (hs (.inr ⟨hy.1.1, hn _ hy.1.2, h⟩))

/-- The local open sets can be assembled with only a countable
global error. -/
theorem shadows {U : Set (Twin S)} (hu : IsOpen U) :
    ∃ W : Set ℝ, IsOpen W ∧ U ⊆ real ⁻¹' closure W ∧ (real ⁻¹' W \ U).Countable := by
  let T := {W : Set ℝ | IsOpen W ∧ (real ⁻¹' W \ U).Countable}
  obtain ⟨A, ha, hs, he⟩ := isOpen_sUnion_countable T fun _ h ↦ h.1
  refine ⟨⋃₀ T, isOpen_sUnion fun _ h ↦ h.1, fun x hx ↦ ?_,
    (ha.biUnion fun W h ↦ (hs h).2).mono fun x hx ↦ ?_⟩
  · obtain ⟨W, hw, h, hc⟩ := shadow hu hx
    exact closure_mono (subset_sUnion_of_mem (show W ∈ T from ⟨hw, hc⟩)) h
  obtain ⟨W, hw, hx'⟩ := mem_sUnion.mp (he ▸ hx.1 : real x ∈ ⋃₀ A)
  exact mem_iUnion₂.mpr ⟨W, hw, hx', hx.2⟩

/-- Having uncountably many labels in every real interval. -/
def Thick (S : Set ℝ) := ∀ U : Set ℝ, IsOpen U → U.Nonempty → ¬ (S ∩ U).Countable

theorem large_open (hs : Thick S) {U : Set (Twin S)} (hu : IsOpen U) (hn : U.Nonempty) :
    ¬ U.Countable := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨W, hw, hxw, hc⟩ := shadow hu hx
  intro h
  apply hs W hw (nonempty_of_mem hxw).of_closure
  refine ((hc.union h).image real).mono fun y hy ↦ ?_
  let z : Twin S := ⟨⟨y, hy.1⟩, true⟩
  exact ⟨z, or_iff_not_imp_right.mpr fun hz ↦ ⟨hy.2, hz⟩, rfl⟩

end TopologyByExample.SplitLuzin
