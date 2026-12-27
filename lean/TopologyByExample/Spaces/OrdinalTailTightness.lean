/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailThick
public import TopologyByExample.Spaces.OrdinalTailSize
public import TopologyByExample.Spaces.OrdinalTailMeagre

/-!
# The tightness threshold at the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [Uncountable I]

theorem no_gdelta (x : Space I) : ¬ IsGδ ({x} : Set (Space I)) := by
  intro h
  obtain ⟨y, hy, he⟩ := increase x ((isOpen_of_isGδ h).mem_nhds (mem_singleton _))
  exact he.ne (congrArg (fun z : Space I ↦ (jumps z.val).ncard) (mem_singleton_iff.mp hy).symm)

theorem no_isolated : ¬ HasIsolatedPoint (Space I) := by
  rintro ⟨x, hx⟩
  exact no_gdelta x hx.isGδ

theorem not_gdelta_points : ¬∀ x : Space I, IsGδ ({x} : Set (Space I)) :=
  fun h ↦ no_gdelta 1 (h _)

theorem tightness_lower : ℵ₁ ≤ tightness (Space I) := by
  apply aleph_one_le_iff.mpr
  by_contra! ht
  have h : ∀ D : Set (Space I), IsClosed D := by
    intro D
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨E, he, hc, hx⟩ := (tightness_le_iff le_rfl).mp ht D x hx
    rw [(PSpace.isClosed_of_countable (le_aleph0_iff_set_countable.mp hc)).closure_eq] at hx
    exact he hx
  exact no_gdelta 1 (isClosed_compl_iff.mp (h {1}ᶜ)).isGδ

theorem not_tight : ¬ CountablyTightSpace (Space I) :=
  fun h ↦ aleph0_lt_aleph_one.not_ge (tightness_lower.trans_eq (tightness_eq_aleph0_iff.mpr h))

theorem tightness_first : tightness (Space I) = ℵ₁ ↔ Slim I := by
  refine ⟨fun h ↦ of_not_not fun hn ↦ (thick_tightness hn).ne' h, fun h ↦
    le_antisymm ?_ tightness_lower⟩
  apply (tightness_le_iff aleph0_lt_aleph_one.le).mpr
  intro D x hx
  by_cases hl : Long I
  · obtain ⟨c, hc⟩ := h.bounded_closure hl hx
    exact ⟨D ∩ level c, inter_subset_left,
      (mk_le_mk_of_subset inter_subset_right).trans (h.level_card c), hc⟩
  exact ⟨D, Subset.rfl, (mk_set_le _).trans ((size I).trans_le (h.small_order hl)), hx⟩

theorem tightness_second (hi : #I = Order.succ ℵ₁) (hs : ¬ Slim I) :
    tightness (Space I) = Order.succ ℵ₁ := by
  refine le_antisymm ?_ (Order.succ_le_of_lt (thick_tightness hs))
  rw [← hi]
  apply (tightness_le_iff (aleph0_le_mk I)).mpr
  exact fun D _ hx ↦ ⟨D, Subset.rfl, (mk_set_le _).trans_eq (size I), hx⟩

end TopologyByExample.OrdinalTail
