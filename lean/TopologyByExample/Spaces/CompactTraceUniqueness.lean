/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceReconstruction
public import TopologyByExample.Spaces.CompactTraceCriterion

/-!
# Comparing trace assignments on the same base

The bijection respecting all labels is continuous precisely for
coordinatewise almost inclusion, hence a homeomorphism precisely for
coordinatewise equality modulo finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.Labels

open Set Topology TopologicalSpace Filter MooreTraces MooreTraces.Data MooreTraces.Data.Space

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)} (hb : IsTopologicalBasis B)
  (A C : Labels B)

/-- The identification respecting the two sets of labels. -/
def relabel : (A.data hb).Space ≃ (C.data hb).Space where
  toFun := (presentation (C.data hb)).identify (A.data hb)
  invFun := (presentation (A.data hb)).identify (C.data hb)
  left_inv := by rintro (x | n) <;> rfl
  right_inv := by rintro (x | n) <;> rfl

theorem continuous_iff (hc : ∀ i : B, IsCompact i.val) :
    Continuous (relabel hb A C) ↔ ∀ i, ∀ᶠ n in atTop, n ∈ A.trace i → n ∈ C.trace i := by
  constructor
  · intro h i
    have hk : IsCompact ((A.data hb).patch i 0) := compact_patch (hc i) 0
    have ho := ((C.data hb).patch_open i 0).preimage h
    have hs : old ⁻¹' (A.data hb).patch i 0 ⊆ old ⁻¹' relabel hb A C ⁻¹' (C.data hb).patch i 0 :=
      Subset.rfl
    filter_upwards [(presentation (A.data hb)).eventual hk ho hs] with n hn
    intro h
    exact (added_patch.mp (hn (added_patch.mpr ⟨h, Nat.zero_le n⟩))).1
  intro h
  refine continuous_def.mpr fun U hu ↦ Data.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨i, k, hi, hs⟩ := patch_of_open hu
    (show old x ∈ U from hx)
  obtain ⟨l, hl⟩ := eventually_atTop.mp (h i)
  refine ⟨i, max k l, hi, ?_⟩
  rintro (y | n) hy
  · exact hs (old_patch.mpr hy)
  exact hs (added_patch.mpr ⟨hl n ((le_max_right _ _).trans hy.2) hy.1,
    (le_max_left _ _).trans hy.2⟩)

theorem homeomorph_iff (hc : ∀ i : B, IsCompact i.val) :
    (∃ e : (A.data hb).Space ≃ₜ (C.data hb).Space, (∀ x, e (old x) = old x) ∧
      ∀ n, e (added n) = added n) ↔
        ∀ i, ∀ᶠ n in atTop, n ∈ A.trace i ↔ n ∈ C.trace i := by
  constructor
  · rintro ⟨e, he, ha⟩ i
    have h₁ : Continuous (relabel hb A C) := by
      convert e.continuous using 1
      exact funext (fun p ↦ by cases p with
        | old x => exact (he x).symm
        | added n => exact (ha n).symm)
    have h₂ : Continuous (relabel hb C A) := by
      convert e.symm.continuous using 1
      exact funext (fun p ↦ by cases p with
        | old x => exact e.eq_symm_apply.mpr (he x)
        | added n => exact e.eq_symm_apply.mpr (ha n))
    filter_upwards [(continuous_iff hb A C hc).mp h₁ i, (continuous_iff hb C A hc).mp h₂ i]
      with n hn hm using ⟨hn, hm⟩
  intro h
  refine ⟨⟨relabel hb A C, (continuous_iff hb A C hc).mpr ?_,
    (continuous_iff hb C A hc).mpr ?_⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  · exact fun i ↦ (h i).mono fun _ hh ↦ hh.mp
  exact fun i ↦ (h i).mono fun _ hh ↦ hh.mpr

end TopologyByExample.CompactTraces.Labels
