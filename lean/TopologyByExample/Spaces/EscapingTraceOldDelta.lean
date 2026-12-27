/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceDevelopment
public import Mathlib.Topology.GDelta.Basic

/-!
# Avoidance and the old copy as a countable intersection

Open covers avoiding the escaping ultrafilters lift to open sets that
exclude all extra points in their intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem old_gdelta : IsGδ (range (old (M := M))) ↔ M.Avoidance := by
  constructor
  · intro h
    obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
    have hu (n : ℕ) (x : X) : old x ∈ U n :=
      mem_iInter.mp (he ▸ (mem_range_self (f := old (M := M)) x)) n
    choose i k hi ht using fun n x ↦ patch_of_open (ho n) (hu n x)
    refine ⟨fun n x ↦ (i n x).val,
      fun n x ↦ ⟨M.core.basis.isOpen (i n x).property, hi n x⟩, fun a ↦ ?_⟩
    by_contra! hn
    have ha : limit a ∈ ⋂ n, U n := by
      refine mem_iInter.mpr fun n ↦ ?_
      obtain ⟨x, hx⟩ := hn n
      exact ht n x (limit_patch.mpr hx)
    rw [← he] at ha
    obtain ⟨x, hx⟩ := ha
    cases hx
  rintro ⟨V, hv, ha⟩
  choose B hb hx hs using fun n x ↦ M.core.basis.exists_subset_of_mem_open
    (hv n x).2 (hv n x).1
  let i (n) (x) : M.core.base := ⟨B n x, hb n x⟩
  let U (n) := ⋃ x : X, M.patch (i n x) (n + 1)
  have ho (n) : IsOpen (U n) := isOpen_iUnion fun x ↦ M.patch_open _ _
  have he : range (old (M := M)) = ⋂ n, U n := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨x, old_patch.mpr (hx n x)⟩
    rintro (x | n | a) hp
    · exact mem_range_self _
    · obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hp n)
      exact (Nat.not_succ_le_self n (added_patch.mp hy).2).elim
    obtain ⟨n, hn⟩ := ha a
    obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hp n)
    exact (hn y (mem_of_superset (limit_patch.mp hy) (hs n y))).elim
  rw [he]
  exact .iInter_of_isOpen ho

theorem developable_iff_old_gdelta :
    Develop.Developable M.Space ↔ Develop.Developable X ∧ IsGδ (range (old (M := M))) := by
  rw [M.old_gdelta, M.developable_iff]

end TopologyByExample.EscapingTraces.Data
