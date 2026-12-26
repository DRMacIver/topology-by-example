/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Local regular open sets

We work with ambient regular open sets lying inside a given open region. Closure
followed by interior makes it possible to combine choices from disjoint regions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} [TopologicalSpace X] {U V A B : Set X} {x : X}

/-- A nonempty regular open subset. -/
def Region (U : Set X) : Prop := IsRegularOpen U ∧ U.Nonempty

/-- The family of regular open subsets of an open set, including the empty set. -/
def RO (U : Set X) : Set (Set X) := {V | IsRegularOpen V ∧ V ⊆ U}

/-- The number of ambient regular open sets in this set. -/
def rho (U : Set X) := #(RO U)

theorem rho_mono (h : U ⊆ V) : rho U ≤ rho V :=
  mk_le_mk_of_subset fun _ hu ↦ ⟨hu.1, hu.2.trans h⟩

theorem regular_inside [RegularSpace X] (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V, IsRegularOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  obtain ⟨W, hw, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  refine ⟨interior (closure W), isRegularOpen_interior_closure _, ?_,
    (closure_minimal (interior_subset.trans hc.closure_eq.subset) hc).trans hs⟩
  rw [hc.closure_eq]
  exact mem_interior_iff_mem_nhds.mpr hw

theorem region_inside [RegularSpace X] (hu : IsOpen U) (hx : U.Nonempty) :
    ∃ V, Region V ∧ V ⊆ U := by
  obtain ⟨x, hx⟩ := hx
  obtain ⟨V, hv, h, ht⟩ := regular_inside hu hx
  exact ⟨V, ⟨hv, x, h⟩, subset_closure.trans ht⟩

theorem regular_sdiff (hu : IsRegularOpen U) (hv : IsOpen V) :
    IsRegularOpen (U \ closure V) := by
  apply hu.inter (t := (closure V)ᶜ)
  rw [IsRegularOpen, closure_compl, interior_compl]
  congr 1
  simpa only [hv.interior_eq] using (closure_interior_idem (s := V))

theorem regular_le_of_closure (hu : IsOpen U) (hv : IsRegularOpen V)
    (h : U ⊆ closure V) : U ⊆ V :=
  (interior_maximal h hu).trans (isRegularOpen_iff.mp hv).subset

theorem regular_mono (h : A ⊆ B) (hb : IsRegularOpen B) :
    interior (closure A) ⊆ B :=
  (interior_mono (closure_mono h)).trans (isRegularOpen_iff.mp hb).subset

theorem local_regular_mono (hu : IsOpen U) (h : A ∩ U ⊆ B) (hb : IsRegularOpen B) :
    interior (closure A) ∩ U ⊆ B := by
  apply regular_le_of_closure (isOpen_interior.inter hu) hb
  rintro x ⟨hx, hxu⟩
  apply mem_closure_iff.mpr
  intro W hw hxm
  obtain ⟨y, ⟨hy, hyu⟩, hya⟩ := mem_closure_iff.mp (interior_subset hx) (W ∩ U)
    (hw.inter hu) ⟨hxm, hxu⟩
  exact ⟨y, hy, h ⟨hya, hyu⟩⟩

/-- In a regular space the regular open sets detect failure of inclusion. -/
theorem difference_region [RegularSpace X] (hu : IsOpen U) (hv : IsRegularOpen V)
    (h : ¬U ⊆ V) : ∃ W, Region W ∧ W ⊆ U ∧ Disjoint W V := by
  obtain ⟨x, hx, hy⟩ := not_subset.mp (mt (regular_le_of_closure hu hv) h)
  obtain ⟨W, hw, hs⟩ := region_inside (hu.sdiff isClosed_closure)
    (show (U \ closure V).Nonempty from ⟨x, hx, hy⟩)
  exact ⟨W, hw, hs.trans sdiff_subset, disjoint_left.mpr fun _ h1 h2 ↦
    (hs h1).2 (subset_closure h2)⟩

end TopologyByExample.NoetherianBase
